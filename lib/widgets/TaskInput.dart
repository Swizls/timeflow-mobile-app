import 'package:flutter/material.dart';

class TaskInput extends StatelessWidget{
  const TaskInput({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            child: ListView(
              children: [
              TextField(
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                ),
              ),
              ],
            )
          ),
        SizedBox.fromSize(size: Size(200, 100)),
        Padding(padding: EdgeInsets.all(8))
        ],
    );
  }
}