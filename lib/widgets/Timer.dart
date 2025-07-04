import 'package:flutter/cupertino.dart';

class Timer extends StatelessWidget{

  const Timer({super.key});

  static const TextStyle style = TextStyle(fontSize: 120);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text("00:00", style: style),
    );
  }
}
