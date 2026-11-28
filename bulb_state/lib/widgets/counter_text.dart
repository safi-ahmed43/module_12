import 'package:flutter/cupertino.dart';

import '../providers/counter_provider.dart';

class CounterText extends StatelessWidget {
  const new({
    super.key,
    required this.counterProvider,
  });

  final CounterProvider counterProvider;

  @override
  Widget build(BuildContext context) {
    return Text(counterProvider.counter.toString(), style: TextStyle(fontSize: 60));
  }
}
