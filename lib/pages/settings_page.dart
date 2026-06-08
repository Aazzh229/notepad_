import 'package:flutter/material.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({
    super.key,
    required this.isDarkMode,
    required this.onThemeChanged,
    required this.noteCount,
    required this.accountCount,
    required this.isLocked,
    required this.onExportPdf,
    required this.onExportWord,
    required this.onShare,
    required this.onToggleLock,
  });

  final bool isDarkMode;
  final ValueChanged<bool> onThemeChanged;
  final int noteCount;
  final int accountCount;
  final bool isLocked;
  final VoidCallback onExportPdf;
  final VoidCallback onExportWord;
  final VoidCallback onShare;
  final VoidCallback onToggleLock;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surface,
              borderRadius: BorderRadius.circular(18),
              boxShadow: [
                BoxShadow(color: Colors.black12, blurRadius: 12, offset: const Offset(0, 6)),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Pengaturan & Ringkasan', style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 12),
                Text('Total catatan: $noteCount', style: Theme.of(context).textTheme.bodyLarge),
                const SizedBox(height: 6),
                Text('Total akun pengguna: $accountCount', style: Theme.of(context).textTheme.bodyLarge),
                const SizedBox(height: 6),
                Text('PIN saat ini: ${isLocked ? 'Terkunci' : 'Tidak terkunci'}', style: Theme.of(context).textTheme.bodyLarge),
                const SizedBox(height: 14),
                SwitchListTile(
                  title: const Text('Mode Gelap'),
                  subtitle: Text(isDarkMode ? 'Aktif' : 'Nonaktif'),
                  value: isDarkMode,
                  onChanged: onThemeChanged,
                  secondary: const Icon(Icons.brightness_6),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton.icon(
            icon: const Icon(Icons.picture_as_pdf),
            label: const Text('Simpan sebagai PDF'),
            onPressed: onExportPdf,
          ),
          const SizedBox(height: 12),
          ElevatedButton.icon(
            icon: const Icon(Icons.description),
            label: const Text('Simpan sebagai Word'),
            onPressed: onExportWord,
          ),
          const SizedBox(height: 12),
          ElevatedButton.icon(
            icon: const Icon(Icons.share),
            label: const Text('Bagikan Notebook'),
            onPressed: onShare,
          ),
          const SizedBox(height: 12),
          ElevatedButton.icon(
            icon: Icon(isLocked ? Icons.lock_open : Icons.lock),
            label: Text(isLocked ? 'Buka Kunci' : 'Kunci Notebook'),
            onPressed: onToggleLock,
          ),
        ],
      ),
    );
  }
}
