import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class IconBadge extends StatelessWidget {
  final int count;
  const IconBadge({
    super.key, required this.count,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 20,
      height: 20,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(50),
        color: Colors.red,
      ),
      alignment: Alignment.center,
      child: Text(
          '$count',
        style: TextStyle(
          color: Colors.white,
          fontSize: 11,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}