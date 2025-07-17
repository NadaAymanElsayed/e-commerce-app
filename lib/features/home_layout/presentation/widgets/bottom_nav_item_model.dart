import 'package:flutter/material.dart';

class BottomNavItemModel {
  final String label;
  final IconData icon; // أو ممكن يكون String path لو هتستخدم صور بدل IconData
  final String routeName; // لو هتحتاج GoRouter يتنقل باسم الـ route

  const BottomNavItemModel({
    required this.label,
    required this.icon,
    required this.routeName,
  });
}
