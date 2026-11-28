import 'package:flutter/material.dart';

import '../providers/bulb_provider.dart';

class Bulb_Switch extends StatelessWidget {
  const new({
    super.key,
    required this.bulbProvider,
  });

  final BulbProvider bulbProvider;

  @override
  Widget build(BuildContext context) {
    return Switch(
      value: bulbProvider.isSwitched,
      onChanged: bulbProvider.switchBulb,
    );
  }
}