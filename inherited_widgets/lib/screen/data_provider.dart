
import 'package:flutter/cupertino.dart';
import 'package:inherited_widgets/inherited_data.dart';

class DataProvider extends StatefulWidget {
  final Widget child;
  const DataProvider({super.key, required this.child});

  @override
  State<DataProvider> createState() => _DataProviderState();
}

class _DataProviderState extends State<DataProvider> {
  int _counter = 0;
  void _increment(){
  setState(() {
    _counter ++;
  });
  }

  @override
  Widget build(BuildContext context) {
    return InheritedData(counter: _counter, increment: _increment, child: widget.child);
  }
}
