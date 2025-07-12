import 'package:flutter/material.dart';

class Task extends StatelessWidget{
  final EdgeInsetsGeometry outerPadding = EdgeInsets.all(10);
  final EdgeInsetsGeometry innerBlockPadding = EdgeInsets.all(20);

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
                Text("10:00-18:00"),
                SizedBox(width: 50,),
                Text("Task description")
              ],
            )
          )
        ),
      ),
    );
  }
}