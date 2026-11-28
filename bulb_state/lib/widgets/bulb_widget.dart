import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../providers/bulb_provider.dart';

class BulbWidget extends StatelessWidget {
  const new({
    super.key,
    required this.bulbProvider,
  });

  final BulbProvider bulbProvider;

  @override
  Widget build(BuildContext context) {
    return Icon(
      Icons.lightbulb,
      size: 200,
      color: bulbProvider.isSwitched ? Colors.amber : Colors.grey,
    );
  }
}