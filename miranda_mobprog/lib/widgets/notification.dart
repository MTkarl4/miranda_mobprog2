import 'package:flutter/material.dart';

class Notification extends StatelessWidget {
  final String name;
  final String post;
  final String description;

  const Notification({
    super.key,
    required this.name,
    required this.post,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        children: [
          const CircleAvatar(
            child: Icon(Icons.person),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name),
                Text(post),
                Text(description),
              ],
            ),
          ),
        ],
      ),
    );
  }
}