import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/bulb_provider.dart';
import '../providers/counter_provider.dart';
import '../widgets/bulb_switch.dart';
import '../widgets/bulb_widget.dart';
import '../widgets/counter_text.dart';
import '../widgets/increment_button.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final bulbProvider = context.watch<BulbProvider>();
    final counterProvider = context.watch<CounterProvider>();
    return Scaffold(
      appBar: AppBar(
        title: Text('Bulb On - Off'),
        centerTitle: true,
        backgroundColor: Colors.deepPurpleAccent,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          spacing: 10,
          children: [
            SizedBox(height: 20),
            Text('Increment Counter'),
            Divider(),
            CounterText(counterProvider: counterProvider),
            IncrementButton(counterProvider: counterProvider),
            Divider(),
            Text('Bulb On Off'),
            Divider(),
            BulbWidget(bulbProvider: bulbProvider),
            Bulb_Switch(bulbProvider: bulbProvider),
          ],
        ),
      ),
    );
  }
}






