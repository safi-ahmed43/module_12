import 'package:flutter/material.dart';

import '../providers/counter_provider.dart';

class IncrementButton extends StatelessWidget {
  const new({
    super.key,
    required this.counterProvider,
  });

  final CounterProvider counterProvider;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: counterProvider.increment,
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.deepPurpleAccent,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      child: Text('Increment'),
    );
  }
}
