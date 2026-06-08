import 'dart:io';

import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../models/notebook_note.dart';

class NoteEditorPage extends StatefulWidget {
  const NoteEditorPage({
    super.key,
    this.note,
  });

  final NotebookNote? note;

  @override
  State<NoteEditorPage> createState() => _NoteEditorPageState();
}

class _NoteEditorPageState extends State<NoteEditorPage> {
  late TextEditingController _titleController;
  late TextEditingController _bodyController;
  final _formKey = GlobalKey<FormState>();
  bool _isModified = false;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.note?.title ?? '');
    _bodyController = TextEditingController(text: widget.note?.body ?? '');
    
    _titleController.addListener(() {
      setState(() => _isModified = true);
    });
    _bodyController.addListener(() {
      setState(() => _isModified = true);
    });
  }

  @override
  void dispose() {
    _titleController.dispose();
    _bodyController.dispose();
    super.dispose();
  }

  void _showSnackbar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  Future<void> _exportNoteAsPdf() async {
    final title = _titleController.text.trim();
    if (title.isEmpty) {
      _showSnackbar('Judul catatan harus diisi terlebih dahulu');
      return;
    }

    final pdf = pw.Document();
    final body = _bodyController.text.trim();

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        build: (context) {
          return [
            pw.Header(
              level: 0,
              child: pw.Text(
                title,
                style: pw.TextStyle(fontSize: 24, fontWeight: pw.FontWeight.bold),
              ),
            ),
            pw.SizedBox(height: 12),
            pw.Paragraph(text: body),
          ];
        },
      ),
    );

    try {
      final directory = await getTemporaryDirectory();
      final filename = title.replaceAll(RegExp(r'[^\w\s]'), '').replaceAll(RegExp(r'\s+'), '_');
      final file = File('${directory.path}/${filename}_${DateTime.now().millisecondsSinceEpoch}.pdf');
      await file.writeAsBytes(await pdf.save());
      _showSnackbar('PDF disimpan: ${file.path}');
    } catch (e) {
      _showSnackbar('Gagal menyimpan PDF: $e');
    }
  }

  Future<void> _exportNoteAsWord() async {
    final title = _titleController.text.trim();
    if (title.isEmpty) {
      _showSnackbar('Judul catatan harus diisi terlebih dahulu');
      return;
    }

    final body = _bodyController.text.trim();
    final buffer = StringBuffer();
    buffer.writeln('<html><body>');
    buffer.writeln('<h1>$title</h1>');
    buffer.writeln('<p>$body</p>');
    buffer.writeln('</body></html>');

    try {
      final directory = await getTemporaryDirectory();
      final filename = title.replaceAll(RegExp(r'[^\w\s]'), '').replaceAll(RegExp(r'\s+'), '_');
      final file = File('${directory.path}/${filename}_${DateTime.now().millisecondsSinceEpoch}.doc');
      await file.writeAsString(buffer.toString());
      _showSnackbar('Word disimpan: ${file.path}');
    } catch (e) {
      _showSnackbar('Gagal menyimpan Word: $e');
    }
  }

  void _saveNote() {
    if (!_formKey.currentState!.validate()) return;

    final now = DateTime.now();
    final note = NotebookNote(
      id: widget.note?.id ?? now.millisecondsSinceEpoch.toString(),
      title: _titleController.text.trim(),
      body: _bodyController.text.trim(),
      createdAt: widget.note?.createdAt ?? now,
      updatedAt: now,
      isPinned: widget.note?.isPinned ?? false,
      deletedAt: widget.note?.deletedAt,
    );

    setState(() => _isModified = false);
    Navigator.of(context).pop(note);
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: !_isModified,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        final shouldSave = await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Catatan belum disimpan'),
            content: const Text('Ingin menyimpan catatan sebelum keluar?'),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(false),
                child: const Text('Jangan simpan'),
              ),
              TextButton(
                onPressed: () => Navigator.of(context).pop(true),
                child: const Text('Simpan'),
              ),
            ],
          ),
        );

        if (shouldSave == true) {
          _saveNote();
        } else if (shouldSave == false) {
          if (context.mounted) Navigator.of(context).pop();
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(widget.note == null ? 'Buat Catatan' : 'Edit Catatan'),
          actions: [
            IconButton(
              tooltip: 'Simpan PDF',
              icon: const Icon(Icons.picture_as_pdf),
              onPressed: _exportNoteAsPdf,
            ),
            IconButton(
              tooltip: 'Simpan Word',
              icon: const Icon(Icons.description),
              onPressed: _exportNoteAsWord,
            ),
            ElevatedButton(
              onPressed: _saveNote,
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.primary,
                foregroundColor: Colors.white,
              ),
              child: const Text(
                'Simpan',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(width: 8),
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextFormField(
                  controller: _titleController,
                  style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w700),
                  decoration: const InputDecoration(
                    hintText: 'Judul catatan',
                    border: InputBorder.none,
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Judul tidak boleh kosong';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: TextFormField(
                    controller: _bodyController,
                    maxLines: null,
                    expands: true,
                    keyboardType: TextInputType.multiline,
                    decoration: const InputDecoration(
                      hintText: 'Tulis catatan di sini...',
                      border: InputBorder.none,
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Isi catatan tidak boleh kosong';
                      }
                      return null;
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
