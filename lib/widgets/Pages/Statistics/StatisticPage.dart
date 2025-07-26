import 'package:flutter/material.dart';

class StatisticPage extends StatelessWidget{
  static const double INNER_PADDING = 5;
  static const double ICON_SIZE = 50;

  final TextStyle numbersStyle = TextStyle(fontSize: 50);

  StatisticPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      padding: EdgeInsets.all(30),
      child: Column(
        children: [
          Material(
            elevation: 12.0,
            clipBehavior: Clip.antiAlias,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                padding: EdgeInsets.all(INNER_PADDING),
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.all(Radius.circular(10)),
                  border: Border.all(
                    color: Colors.white10,
                    width: 2
                  )
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: 30,
                  children: [
                    TextButton(onPressed: () {}, child: Text("Year")),
                    TextButton(onPressed: () {}, style: ButtonStyle(backgroundColor: WidgetStateProperty.all(Colors.white), foregroundColor: WidgetStateProperty.all(Colors.black)), child: Text("Month")),
                    TextButton(onPressed: () {}, child: Text("Week")),
                  ],
                ),
              ),
            ),
          ),
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _blockBuilder(Icons.access_time_filled, "44.4/160"),
                SizedBox(width: 50,),
                _blockBuilder(Icons.monetization_on, "505\u{20AC}")
              ],
            ),
          ),
        ],
      ),
    );
  }

  //WIDGETS

  Column _blockBuilder(IconData icon, String text) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, size: ICON_SIZE,),
        Text(text, style: numbersStyle,),
      ],
    );
  }
}