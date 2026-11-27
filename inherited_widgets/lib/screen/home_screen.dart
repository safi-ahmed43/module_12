import 'package:flutter/material.dart';
import 'package:inherited_widgets/inherited_data.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int counter =0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Counter'),
        centerTitle: true,
        backgroundColor: Colors.deepPurpleAccent,
      ),
      body: Middle_Text(),
      floatingActionButton: IncrementButton()
    );
  }
}

class Middle_Text extends StatelessWidget {
  new({
    super.key,
  });


  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: .center,
        children: [
          Counter(),
          Text('You Have Pushed the button this many items')
        ],
      ),
    );
  }
}

class Counter extends StatelessWidget {
  new({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final counter = InheritedData.of(context).counter;
    return Text('$counter',style: TextStyle(fontSize: 40),);
  }
}


class IncrementButton extends StatelessWidget {
  const IncrementButton({super.key});

  @override
  Widget build(BuildContext context) {
    final data = InheritedData.of(context);
    return FloatingActionButton(
      onPressed: data.increment,
      tooltip: 'Increment',
      child: Icon(Icons.add),
    );
  }
}
