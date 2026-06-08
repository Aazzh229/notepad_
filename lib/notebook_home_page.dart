import 'package:flutter/material.dart';

import 'models/notebook_note.dart';
import 'pages/note_editor_page.dart';
import 'pages/notes_page.dart';

enum NoteSortOption { pinnedFirst, newest, oldest, titleAZ, titleZA }

extension NoteSortOptionLabel on NoteSortOption {
  String get label {
    switch (this) {
      case NoteSortOption.pinnedFirst:
        return 'Pinned terlebih dahulu';
      case NoteSortOption.newest:
        return 'Terbaru';
      case NoteSortOption.oldest:
        return 'Terlama';
      case NoteSortOption.titleAZ:
        return 'Judul A–Z';
      case NoteSortOption.titleZA:
        return 'Judul Z–A';
    }
  }
}

class NotebookHomePage extends StatefulWidget {
  const NotebookHomePage({
    super.key,
    required this.isDarkMode,
    required this.onThemeChanged,
  });

  final bool isDarkMode;
  final ValueChanged<bool> onThemeChanged;

  @override
  State<NotebookHomePage> createState() => _NotebookHomePageState();
}

class _NotebookHomePageState extends State<NotebookHomePage> {
  final List<NotebookNote> _notes = [];
  final Set<String> _selectedNoteIds = {};
  bool _locked = false;
  String _pin = '1234';
  int _selectedTabIndex = 0;
  bool _isSearching = false;
  String _searchQuery = '';
  NoteSortOption _sortOption = NoteSortOption.pinnedFirst;

  List<NotebookNote> get _activeNotes => _notes.where((note) => !note.isDeleted).toList();
  List<NotebookNote> get _deletedNotes => _notes.where((note) => note.isDeleted).toList();

  bool get _selectionMode => _selectedNoteIds.isNotEmpty;

  List<NotebookNote> get _visibleNotes {
    final source = _selectedTabIndex == 0 ? _activeNotes : _deletedNotes;
    final query = _searchQuery.trim().toLowerCase();
    final filtered = source.where((note) {
      if (query.isEmpty) return true;
      return note.title.toLowerCase().contains(query) || note.body.toLowerCase().contains(query);
    }).toList();

    filtered.sort(_compareNotes);
    return filtered;
  }

  int _compareNotes(NotebookNote a, NotebookNote b) {
    switch (_sortOption) {
      case NoteSortOption.pinnedFirst:
        final pinnedA = a.isPinned ? 0 : 1;
        final pinnedB = b.isPinned ? 0 : 1;
        if (pinnedA != pinnedB) return pinnedA.compareTo(pinnedB);
        return b.updatedAt.compareTo(a.updatedAt);
      case NoteSortOption.newest:
        return b.updatedAt.compareTo(a.updatedAt);
      case NoteSortOption.oldest:
        return a.updatedAt.compareTo(b.updatedAt);
      case NoteSortOption.titleAZ:
        return a.title.toLowerCase().compareTo(b.title.toLowerCase());
      case NoteSortOption.titleZA:
        return b.title.toLowerCase().compareTo(a.title.toLowerCase());
    }
  }

  @override
  void initState() {
    super.initState();
    _notes.addAll([
      NotebookNote(
        id: 'note-1',
        title: 'Rencana desain',
        body: 'Buat tampilan dengan warna lembut dan font formal. Tambahkan fitur simpan sebagai PDF / Word.',
        createdAt: DateTime.now().subtract(const Duration(days: 1)),
        updatedAt: DateTime.now().subtract(const Duration(days: 1)),
      ),
    ]);
    _purgeExpiredNotes();
  }

  void _purgeExpiredNotes() {
    setState(() {
      _notes.removeWhere((note) => note.willBeRemoved);
      _selectedNoteIds.removeWhere((id) => !_notes.any((note) => note.id == id));
    });
  }

  void _showSnackbar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  Future<void> _openNoteEditor({NotebookNote? note}) async {
    final result = await Navigator.of(context).push<NotebookNote>(
      MaterialPageRoute(
        builder: (context) => NoteEditorPage(note: note),
      ),
    );

    if (result == null) return;

    setState(() {
      if (note == null) {
        _notes.add(result);
        _showSnackbar('Catatan baru berhasil ditambahkan');
      } else {
        note.title = result.title;
        note.body = result.body;
        note.updatedAt = DateTime.now();
        _showSnackbar('Catatan diperbarui');
      }
    });
  }

  void _toggleSelection(NotebookNote note) {
    setState(() {
      if (_selectedNoteIds.contains(note.id)) {
        _selectedNoteIds.remove(note.id);
      } else {
        _selectedNoteIds.add(note.id);
      }
    });
  }

  void _clearSelection() {
    setState(() {
      _selectedNoteIds.clear();
    });
  }

  void _deleteNoteToBin(NotebookNote note) {
    setState(() {
      note.deletedAt = DateTime.now();
      _selectedNoteIds.remove(note.id);
    });
    _showSnackbar('Catatan dipindahkan ke recycle bin');
  }

  void _restoreNote(NotebookNote note) {
    setState(() {
      note.deletedAt = null;
      _selectedNoteIds.remove(note.id);
    });
    _showSnackbar('Catatan dipulihkan');
  }

  void _deleteNoteForever(NotebookNote note) {
    setState(() {
      _notes.removeWhere((item) => item.id == note.id);
      _selectedNoteIds.remove(note.id);
    });
    _showSnackbar('Catatan dihapus permanen');
  }

  void _deleteSelected() {
    final idsToDelete = Set<String>.from(_selectedNoteIds);
    if (_selectedTabIndex == 0) {
      setState(() {
        for (final note in _notes.where((note) => idsToDelete.contains(note.id))) {
          note.deletedAt = DateTime.now();
        }
        _selectedNoteIds.clear();
      });
      _showSnackbar('Catatan terpilih dipindahkan ke recycle bin');
    } else {
      setState(() {
        _notes.removeWhere((note) => idsToDelete.contains(note.id));
        _selectedNoteIds.clear();
      });
      _showSnackbar('Catatan terpilih dihapus permanen');
    }
  }

  void _restoreSelected() {
    setState(() {
      for (final note in _notes.where((note) => _selectedNoteIds.contains(note.id))) {
        note.deletedAt = null;
      }
      _selectedNoteIds.clear();
    });
    _showSnackbar('Catatan terpilih dipulihkan');
  }

  void _togglePin(NotebookNote note) {
    setState(() {
      note.isPinned = !note.isPinned;
    });
    _showSnackbar(note.isPinned ? 'Catatan dipin' : 'Pin dicabut');
  }

  Future<void> _showPinDialog({required bool enterNewPin}) async {
    final pinController = TextEditingController();
    final confirmController = TextEditingController();
    final formKey = GlobalKey<FormState>();
    final isUnlocking = !enterNewPin;

    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          title: Text(isUnlocking ? 'Buka Kunci Notebook' : 'Atur PIN Notebook'),
          content: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: pinController,
                  keyboardType: TextInputType.number,
                  obscureText: true,
                  decoration: const InputDecoration(labelText: 'PIN'),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Masukkan PIN';
                    }
                    if (value.trim().length < 4) {
                      return 'PIN minimal 4 digit';
                    }
                    if (!enterNewPin && value.trim() != _pin) {
                      return 'PIN salah';
                    }
                    return null;
                  },
                ),
                if (!isUnlocking) const SizedBox(height: 12),
                if (!isUnlocking)
                  TextFormField(
                    controller: confirmController,
                    keyboardType: TextInputType.number,
                    obscureText: true,
                    decoration: const InputDecoration(labelText: 'Ulangi PIN'),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Ulangi PIN';
                      }
                      if (value.trim() != pinController.text.trim()) {
                        return 'PIN tidak cocok';
                      }
                      return null;
                    },
                  ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Batal'),
            ),
            ElevatedButton(
              onPressed: () {
                if (!formKey.currentState!.validate()) return;
                if (enterNewPin) {
                  setState(() {
                    _pin = pinController.text.trim();
                    _locked = true;
                  });
                  _showSnackbar('Notebook terkunci dengan PIN baru');
                } else {
                  setState(() {
                    _locked = false;
                  });
                  _showSnackbar('Notebook terbuka');
                }
                Navigator.of(context).pop();
              },
              child: Text(isUnlocking ? 'Buka' : 'Simpan PIN'),
            ),
          ],
        );
      },
    );
  }

  void _toggleSearch() {
    setState(() {
      _isSearching = !_isSearching;
      if (!_isSearching) {
        _searchQuery = '';
      }
    });
  }

  PreferredSizeWidget _buildAppBar() {
    final title = _selectionMode
        ? '${_selectedNoteIds.length} terpilih'
        : _selectedTabIndex == 0
            ? 'Catatan'
            : 'Recycle Bin';

    return AppBar(
      title: _isSearching
          ? TextField(
              autofocus: true,
              decoration: InputDecoration(
                hintText: 'Cari catatan...',
                hintStyle: TextStyle(
                  color: Theme.of(context).colorScheme.onSurface.withAlpha((0.5 * 255).round()),
                ),
                border: InputBorder.none,
              ),
              style: TextStyle(
                color: Theme.of(context).colorScheme.onSurface,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
              onChanged: (value) => setState(() => _searchQuery = value),
            )
          : Text(title),
      actions: [
        if (_selectionMode) ...[
          IconButton(
            tooltip: 'Batal pilih',
            icon: const Icon(Icons.close),
            onPressed: _clearSelection,
          ),
          if (_selectedTabIndex == 1)
            IconButton(
              tooltip: 'Pulihkan terpilih',
              icon: const Icon(Icons.restore),
              onPressed: _restoreSelected,
            ),
          IconButton(
            tooltip: _selectedTabIndex == 0 ? 'Hapus ke recycle bin' : 'Hapus permanen',
            icon: Icon(_selectedTabIndex == 0 ? Icons.delete : Icons.delete_forever),
            onPressed: _deleteSelected,
          ),
        ] else ...[
          IconButton(
            tooltip: _isSearching ? 'Tutup pencarian' : 'Cari catatan',
            icon: Icon(_isSearching ? Icons.close : Icons.search),
            onPressed: _toggleSearch,
          ),
          PopupMenuButton<NoteSortOption>(
            tooltip: 'Urutkan',
            icon: const Icon(Icons.sort),
            onSelected: (option) => setState(() {
              _sortOption = option;
            }),
            itemBuilder: (context) => NoteSortOption.values
                .map(
                  (option) => PopupMenuItem(
                    value: option,
                    child: Text(option.label),
                  ),
                )
                .toList(),
          ),
          IconButton(
            tooltip: _locked ? 'Buka Kunci' : 'Kunci Notebook',
            icon: Icon(_locked ? Icons.lock_open : Icons.lock),
            onPressed: () => _showPinDialog(enterNewPin: !_locked),
          ),
        ],
      ],
      bottom: !_isSearching
          ? PreferredSize(
              preferredSize: const Size.fromHeight(24),
              child: Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Text(
                  _selectionMode
                      ? ''
                      : _selectedTabIndex == 0
                          ? 'Urutkan: ${_sortOption.label}'
                          : 'Catatan yang dihapus akan terhapus permanen setelah 30 hari.',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.white70),
                ),
              ),
            )
          : null,
    );
  }

  Widget _buildContent() {
    return NotesPage(
      notes: _visibleNotes,
      selectedNoteIds: _selectedNoteIds,
      isRecycleBin: _selectedTabIndex == 1,
      onToggleSelection: _toggleSelection,
      onNoteTap: (note) {
        if (_selectionMode) {
          _toggleSelection(note);
          return;
        }
        if (_selectedTabIndex == 0) {
          _openNoteEditor(note: note);
        }
      },
      onEditNote: (note) => _openNoteEditor(note: note),
      onDeleteNote: _deleteNoteToBin,
      onRestoreNote: _restoreNote,
      onDeletePermanently: _deleteNoteForever,
      onTogglePin: _togglePin,
    );
  }

  Widget? _buildFloatingActionButton() {
    if (_locked || _selectionMode || _selectedTabIndex == 1) {
      return null;
    }
    return FloatingActionButton(
      onPressed: () => _openNoteEditor(),
      tooltip: 'Tambah Catatan',
      child: const Icon(Icons.note_add),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: Stack(
        children: [
          _buildContent(),
          if (_locked)
            Positioned.fill(
              child: Container(
                color: Color.fromRGBO(255, 255, 255, 0.94),
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Card(
                      elevation: 20,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.lock, size: 56, color: Colors.blueGrey),
                            const SizedBox(height: 16),
                            const Text('Notebook terkunci', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700)),
                            const SizedBox(height: 10),
                            const Text('Masukkan PIN untuk membuka akses.', textAlign: TextAlign.center),
                            const SizedBox(height: 20),
                            ElevatedButton(
                              onPressed: () => _showPinDialog(enterNewPin: false),
                              child: const Text('Buka dengan PIN'),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
      floatingActionButton: _buildFloatingActionButton(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedTabIndex,
        selectedItemColor: Theme.of(context).colorScheme.primary,
        unselectedItemColor: Theme.of(context).colorScheme.onSurface.withAlpha((0.6 * 255).round()),
        backgroundColor: Theme.of(context).colorScheme.surface,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.note), label: 'Catatan'),
          BottomNavigationBarItem(icon: Icon(Icons.delete), label: 'Recycle Bin'),
        ],
        onTap: (index) {
          setState(() {
            _selectedTabIndex = index;
            _clearSelection();
          });
        },
      ),
    );
  }
}
