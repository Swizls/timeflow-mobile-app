import 'package:flutter/material.dart';

class TaskInput extends StatefulWidget {
  final TextEditingController textEditingController;
  final VoidCallback onPressCallback;

  TaskInput({super.key, required TextEditingController textEditingController, required VoidCallback onPressCallback}) :
    this.textEditingController = textEditingController,
    this.onPressCallback = onPressCallback;

  @override
  State<TaskInput> createState() => _TaskInputState();
}

class _TaskInputState extends State<TaskInput> {
  Color get _backgroundColor => Color.fromRGBO(40, 40, 40, 0.5);

  EdgeInsets get _outerPadding => EdgeInsets.only(right: 10, left: 10, top: 50, bottom: 50);

  EdgeInsets get _innerPadding => EdgeInsets.all(20);

  bool get isTextFieldEmpty => widget.textEditingController.text.isEmpty;

  final Icon playIcon = Icon(Icons.play_arrow);
  final Icon pauseIcon = Icon(Icons.pause);

  late Icon _buttonIcon = playIcon;
  bool _isTimerStarted = false;

  @override
  void initState(){
    super.initState();
    _buttonIcon = playIcon;
  }

  void onButtonPress(){
    _isTimerStarted = !_isTimerStarted;
    if(_isTimerStarted) {
      _buttonIcon = Icon(Icons.pause);
    }
    else {
      _buttonIcon = Icon(Icons.play_arrow);
    }

    widget.onPressCallback.call();

    setState(() {});
  }


  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.bottomCenter,
      child: SizedBox(
        height: 200,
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
                      controller: widget.textEditingController,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30.0),
                          borderSide: BorderSide(width: 0.2, strokeAlign: 0.1),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 20),
                  Container(
                    width: 48,
                    height: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.deepPurpleAccent,
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      icon: _buttonIcon,
                      onPressed: onButtonPress,
                      iconSize: 28,
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
