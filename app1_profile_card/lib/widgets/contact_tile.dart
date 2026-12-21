import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../models/student.dart';

/// A single contact row. Tapping it copies the value to the clipboard.
class ContactTile extends StatelessWidget {
  const ContactTile({super.key, required this.info});

  final ContactInfo info;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(info.icon, color: Theme.of(context).colorScheme.primary),
      title: Text(info.label),
      subtitle: Text(info.value),
      trailing: const Icon(Icons.copy, size: 18),
      onTap: () {
        Clipboard.setData(ClipboardData(text: info.value));
        ScaffoldMessenger.of(context)
          ..clearSnackBars()
          ..showSnackBar(
            SnackBar(content: Text('${info.label} copied to clipboard')),
          );
      },
    );
  }
}
