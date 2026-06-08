import 'package:flutter/material.dart';

import '../models/notebook_note.dart';

class NotesPage extends StatelessWidget {
  const NotesPage({
    super.key,
    required this.notes,
    required this.selectedNoteIds,
    required this.isRecycleBin,
    required this.onToggleSelection,
    required this.onNoteTap,
    required this.onEditNote,
    required this.onDeleteNote,
    required this.onRestoreNote,
    required this.onDeletePermanently,
    required this.onTogglePin,
  });

  final List<NotebookNote> notes;
  final Set<String> selectedNoteIds;
  final bool isRecycleBin;
  final void Function(NotebookNote) onToggleSelection;
  final void Function(NotebookNote) onNoteTap;
  final void Function(NotebookNote) onEditNote;
  final void Function(NotebookNote) onDeleteNote;
  final void Function(NotebookNote) onRestoreNote;
  final void Function(NotebookNote) onDeletePermanently;
  final void Function(NotebookNote) onTogglePin;

  @override
  Widget build(BuildContext context) {
    if (notes.isEmpty) {
      return Center(
        child: Text(
          isRecycleBin
              ? 'Recycle bin kosong. Catatan yang dihapus akan tersimpan di sini selama 30 hari sebelum dihapus permanen.'
              : 'Belum ada catatan. Ketuk + untuk membuat catatan baru.',
          style: Theme.of(context).textTheme.bodyLarge,
          textAlign: TextAlign.center,
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: notes.length,
      itemBuilder: (context, index) {
        final note = notes[index];
        final selected = selectedNoteIds.contains(note.id);
        final deletedDays = note.deletedDaysAgo;
        final isAlmostExpired = note.willBeRemoved == false && note.isDeleted && deletedDays >= 20;

        return Card(
          margin: const EdgeInsets.only(bottom: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          color: selected ? Theme.of(context).colorScheme.primary.withAlpha((0.14 * 255).round()) : null,
          child: InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: () => onNoteTap(note),
            onLongPress: () => onToggleSelection(note),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (selected)
                    Padding(
                      padding: const EdgeInsets.only(right: 12, top: 4),
                      child: Icon(Icons.check_circle, color: Theme.of(context).colorScheme.primary),
                    )
                  else
                    Padding(
                      padding: const EdgeInsets.only(right: 12, top: 4),
                      child: Icon(
                        note.isPinned ? Icons.push_pin : Icons.sticky_note_2,
                        color: note.isPinned ? Colors.amber.shade700 : Theme.of(context).colorScheme.onSurface,
                      ),
                    ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                note.title,
                                style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
                              ),
                            ),
                            if (note.isPinned)
                              const Padding(
                                padding: EdgeInsets.only(left: 6),
                                child: Icon(Icons.push_pin, size: 18, color: Colors.amber),
                              ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          note.body,
                          maxLines: 4,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        const SizedBox(height: 10),
                        Wrap(
                          runSpacing: 4,
                          spacing: 8,
                          children: [
                            Text(
                              'Diperbarui: ${note.updatedAt.toLocal().toString().split('.').first}',
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                            if (note.isDeleted) ...[
                              Text(
                                'Dihapus $deletedDays hari lalu',
                                style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.redAccent),
                              ),
                              if (isAlmostExpired)
                                Text(
                                  'Akan terhapus permanen dalam ${30 - deletedDays} hari',
                                  style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.orangeAccent),
                                ),
                            ],
                          ],
                        ),
                      ],
                    ),
                  ),
                  PopupMenuButton<String>(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    itemBuilder: (context) {
                      if (isRecycleBin) {
                        return [
                          const PopupMenuItem(value: 'restore', child: Text('Pulihkan')),
                          const PopupMenuItem(value: 'delete_forever', child: Text('Hapus permanen')),
                        ];
                      }
                      return [
                        const PopupMenuItem(value: 'edit', child: Text('Edit')),
                        PopupMenuItem(
                          value: 'pin',
                          child: Text(note.isPinned ? 'Lepas pin' : 'Pin'),
                        ),
                        const PopupMenuItem(value: 'delete', child: Text('Hapus ke recycle bin')),
                      ];
                    },
                    onSelected: (value) {
                      if (value == 'edit') {
                        onEditNote(note);
                      } else if (value == 'delete') {
                        onDeleteNote(note);
                      } else if (value == 'pin') {
                        onTogglePin(note);
                      } else if (value == 'restore') {
                        onRestoreNote(note);
                      } else if (value == 'delete_forever') {
                        onDeletePermanently(note);
                      }
                    },
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
