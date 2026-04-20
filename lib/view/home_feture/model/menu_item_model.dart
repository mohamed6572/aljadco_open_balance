import 'package:flutter/material.dart';

class MenuItemModel {
  final IconData icon;
  final String title;
  final List<MenuChildItem>? children;
  final Widget? widget; // If no children, this widget will open

  MenuItemModel({
    required this.icon,
    required this.title,
    this.children,
    this.widget,
  });
}

class MenuChildItem {
  final int id;
  final String text;
  final Widget widget;

  MenuChildItem({
    required this.id,
    required this.text,
    required this.widget,
  });
}
