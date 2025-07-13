import 'package:flutter/material.dart';

class Task extends StatelessWidget{
  final EdgeInsetsGeometry outerPadding = EdgeInsets.all(10);
  final EdgeInsetsGeometry innerBlockPadding = EdgeInsets.all(20);
  final String time;
  final String description;

  Task({super.key, required DateTime time, required String description}) :
        time = "${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}",
        description = description;

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Padding(
        padding: outerPadding,
        child: Material(
          color: Colors.black12,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(22.0),
          ),
          elevation: 12.0,
          clipBehavior: Clip.antiAlias,
          child: Padding(
            padding: innerBlockPadding,
            child: Row(
              children: [
                Text(time),
                SizedBox(width: 50,),
                Text(description)
              ],
            )
          )
        ),
      ),
    );
  }
}