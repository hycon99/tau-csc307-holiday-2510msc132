import 'package:flutter/material.dart';

import '../models/student.dart';
import '../widgets/contact_tile.dart';
import '../widgets/profile_header.dart';
import '../widgets/section_card.dart';

/// Responsive profile screen: one column on phones, two columns on wide
/// screens (tablets / landscape).
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({
    super.key,
    required this.isDark,
    required this.onToggleTheme,
  });

  final bool isDark;
  final VoidCallback onToggleTheme;

  @override
  Widget build(BuildContext context) {
    const student = Student.sample;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Digital ID'),
        actions: [
          Icon(isDark ? Icons.dark_mode : Icons.light_mode),
          Switch(value: isDark, onChanged: (_) => onToggleTheme()),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isWide = constraints.maxWidth >= 720;

            const header = ProfileHeader(student: student);
            final details = Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SectionCard(title: 'About me', child: Text(student.bio)),
                const SizedBox(height: 16),
                SectionCard(
                  title: 'Contact',
                  child: Column(
                    children: [
                      for (final c in student.contacts) ContactTile(info: c),
                    ],
                  ),
                ),
              ],
            );

            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 960),
                  child: isWide
                      ? Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Expanded(flex: 2, child: header),
                            const SizedBox(width: 16),
                            Expanded(flex: 3, child: details),
                          ],
                        )
                      : Column(
                          children: [
                            header,
                            const SizedBox(height: 16),
                            details,
                          ],
                        ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
