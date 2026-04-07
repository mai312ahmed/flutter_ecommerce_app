import 'package:flutter/material.dart';

class BottomTabItem {
  final IconData icon;
  final String label;

  const BottomTabItem({required this.icon, required this.label});
}

const List<BottomTabItem> bottomTabItems = [
  BottomTabItem(icon: Icons.home_rounded, label: 'menu.home'),
  BottomTabItem(icon: Icons.grid_view_rounded, label: 'menu.categories'),
  BottomTabItem(icon: Icons.receipt_long_rounded, label: 'menu.orders'),
  BottomTabItem(icon: Icons.person_rounded, label: 'menu.profile'),
];
