import 'package:flutter/material.dart';

Widget sectionTitle(String title, {bool showAll = false}) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 8.0),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        if (showAll)
          const Text(
            "See All",
            style: TextStyle(color: Colors.teal),
          ),
      ],
    ),
  );
}
