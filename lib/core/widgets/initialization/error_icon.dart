import 'package:flutter/material.dart';

class ErrorIcon extends StatelessWidget {
  const ErrorIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.red.shade100,
        shape: BoxShape.circle,
      ),
      child: Icon(
        Icons.cloud_off_rounded,
        color: Colors.red.shade700,
        size: 64,
      ),
    );
  }
}
