import 'package:bulb_state/providers/bulb_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final bulbProvider = context.watch<BulbProvider>();
    return Scaffold(
      appBar: AppBar(
        title: Text('Bulb On - Off'),
        centerTitle: true,
        backgroundColor: Colors.deepPurpleAccent,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            Icon(Icons.lightbulb,size: 200,color: bulbProvider.isSwitched ? Colors.amber: Colors.grey),
            Switch(
                value: bulbProvider.isSwitched,
                onChanged: bulbProvider.switchBulb)
          ],

        ),
      ),
    );
  }
}
