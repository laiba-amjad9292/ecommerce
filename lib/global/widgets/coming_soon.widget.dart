import 'package:flutter/material.dart';

class ComingSoon extends StatelessWidget {
  final String message;
  final IconData icon;
  final double iconSize;

  const ComingSoon({
    Key? key,
    this.message = 'Coming Soon',
    this.icon = Icons.hourglass_empty,
    this.iconSize = 64,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: iconSize,
            color: Colors.grey[600],
          ),
          const SizedBox(height: 16),
          Text(
            message,
            style: TextStyle(
              fontSize: 20,
              color: Colors.grey[800],
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
