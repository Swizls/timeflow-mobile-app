import 'package:flutter/material.dart';

class TaskInput extends StatelessWidget{
  const TaskInput({super.key});

  Color get backgroundColor => Color.fromRGBO(40, 40, 40, 0.5);
  EdgeInsets get outerPadding => EdgeInsets.all(50);
  EdgeInsets get edgeInsets => EdgeInsets.only(right: 20, left: 20);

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
            elevation: 18.0,
            clipBehavior: Clip.antiAlias,
            child: Padding(
              padding: edgeInsets,
              child:  Row(
                children: [
                  Expanded(
                    flex: 4,
                    child: TextField(
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30.0),
                          borderSide: BorderSide(width: 0.2, strokeAlign: 0.1)
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 20, height: 100,),
                  Expanded(
                    flex: 1,
                    child: FilledButton(
                        onPressed: () {},
                        child: Text("Start Timer")
                    )
                  ),
              ]),
            )
          )
        )
    );
  }
}