import 'package:fabro_timer/Controllers/TimerController.dart';
import 'package:fabro_timer/widgets/TimerButton.dart';
import 'package:flutter/material.dart';

class TaskInput extends StatelessWidget{
  final TimerController _controller;

  Color get backgroundColor => Color.fromRGBO(40, 40, 40, 0.5);
  EdgeInsets get outerPadding => EdgeInsets.all(50);
  EdgeInsets get innerPadding => EdgeInsets.all(40);

  const TaskInput({super.key, required TimerController controller}) : _controller = controller;

  @override
  Widget build(BuildContext context) {
    return Container(
        alignment: Alignment.bottomCenter,
        child: Padding(
          padding: outerPadding,
          child: Material(
            color: backgroundColor,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(22.0)),
            elevation: 12.0,
            clipBehavior: Clip.antiAlias,
            child: Padding(
              padding: innerPadding,
              child:  Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    flex: 5,
                    child: TextField(
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30.0),
                          borderSide: BorderSide(width: 0.2, strokeAlign: 0.1),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 20,),
                  TimerButton(controller: _controller,),
                ]),
            )
          )
        )
    );
  }
}