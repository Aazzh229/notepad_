import 'package:flutter/material.dart';

import '../models/user_account.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({
    super.key,
    required this.accounts,
    required this.onEditAccount,
    required this.onDeleteAccount,
    required this.onAddAccount,
  });

  final List<UserAccount> accounts;
  final void Function(UserAccount?) onEditAccount;
  final void Function(UserAccount) onDeleteAccount;
  final VoidCallback onAddAccount;

  @override
  Widget build(BuildContext context) {
    if (accounts.isEmpty) {
      return Center(
        child: Text(
          'Tidak ada akun pengguna. Tambahkan akun untuk mencatat nama dan email.',
          style: Theme.of(context).textTheme.bodyLarge,
          textAlign: TextAlign.center,
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: accounts.length,
      itemBuilder: (context, index) {
        final account = accounts[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            title: Text(account.name, style: const TextStyle(fontWeight: FontWeight.w700)),
            subtitle: Text(account.email),
            trailing: PopupMenuButton<String>(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              itemBuilder: (context) => [
                const PopupMenuItem(value: 'edit', child: Text('Edit')),
                const PopupMenuItem(value: 'delete', child: Text('Hapus')),
              ],
              onSelected: (value) {
                if (value == 'edit') {
                  onEditAccount(account);
                } else if (value == 'delete') {
                  onDeleteAccount(account);
                }
              },
            ),
          ),
        );
      },
    );
  }
}
