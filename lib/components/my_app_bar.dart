import 'package:flutter/material.dart';

PreferredSizeWidget MyAppBar({
  required IconData icon,
  required String title,
  required IconData icon2,
}) {
  return AppBar(
    leading: Icon(icon, size: 30.0),
    title: Center(
      child: Text(
        title,
        style: TextStyle(fontSize: 30, fontFamily: 'Pacifico'),
      ),
    ),
    actions: [Icon(icon2, size: 30.0), SizedBox(width: 20)],
  );
}
