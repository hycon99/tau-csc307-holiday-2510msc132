import 'package:flutter/material.dart';

/// One row in the contact list (icon + label + value).
class ContactInfo {
  const ContactInfo({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;
}

/// All the data shown on the digital ID card.
class Student {
  const Student({
    required this.fullName,
    required this.matricNo,
    required this.department,
    required this.level,
    required this.bio,
    required this.contacts,
  });

  final String fullName;
  final String matricNo;
  final String department;
  final String level;
  final String bio;
  final List<ContactInfo> contacts;

  /// First letters of the first two names, used inside the avatar.
  String get initials {
    final parts = fullName.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty || parts.first.isEmpty) return '?';
    final second = parts.length > 1 ? parts[1][0] : '';
    return (parts.first[0] + second).toUpperCase();
  }

  // TODO: edit the email, phone, location and GitHub values below.
  static const Student sample = Student(
    fullName: 'Muritala Fawas Ayomide',
    matricNo: '25/10MSC132',
    department: 'Computer Science',
    level: '300 Level',
    bio: 'Computer Science student who enjoys building mobile apps with '
        'Flutter. Interested in clean code, problem solving and learning '
        'something new every day.',
    contacts: [
      ContactInfo(
        icon: Icons.email_outlined,
        label: 'Email',
        value: 'your.email@example.com',
      ),
      ContactInfo(
        icon: Icons.phone_outlined,
        label: 'Phone',
        value: '+234 800 000 0000',
      ),
      ContactInfo(
        icon: Icons.location_on_outlined,
        label: 'Location',
        value: 'Nigeria',
      ),
      ContactInfo(
        icon: Icons.code,
        label: 'GitHub',
        value: 'github.com/your-username',
      ),
    ],
  );
}
