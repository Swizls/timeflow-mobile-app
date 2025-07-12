import 'package:fabro_timer/Controllers/TimerController.dart';
import 'package:fabro_timer/widgets/Pages/Home/TimerButton.dart';
import 'package:flutter/material.dart';

class TaskInput extends StatelessWidget {
  final TimerController _controller;
  final TextEditingController _textEditingController;

  Color get _backgroundColor => Color.fromRGBO(40, 40, 40, 0.5);
  EdgeInsets get _outerPadding => EdgeInsets.only(right: 10, left: 10, top: 50, bottom: 50);
  EdgeInsets get _innerPadding => EdgeInsets.all(20);

  bool get isTextFieldEmpty => _textEditingController.text.isEmpty;

  TaskInput({super.key, required TimerController controller})
    : _controller = controller,
      _textEditingController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.bottomCenter,
      child: Padding(
        padding: _outerPadding,
        child: Material(
          color: _backgroundColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(22.0),
          ),
          elevation: 12.0,
          clipBehavior: Clip.antiAlias,
          child: Padding(
            padding: _innerPadding,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  flex: 5,
                  child: TextField(
                    controller: _textEditingController,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30.0),
                        borderSide: BorderSide(width: 0.2, strokeAlign: 0.1),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 20),
                TimerButton(controller: _controller, taskInput: this,)
              ],
            ),
          ),
        ),
      ),
    );
  }
}
