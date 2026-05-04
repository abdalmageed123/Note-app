import 'package:flutter/material.dart';
import 'package:project/main.dart';

Widget emptyState(String text) {
  return Center(
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.inbox, size: 80, color:primaryGreen ),
        const SizedBox(height: 16),
        Text(
          text,
          style: const TextStyle(fontSize: 18, color: Colors.grey),
        ),
      ],
    ),
  );
}
