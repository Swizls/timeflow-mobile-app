import 'package:flutter/material.dart';

class TaskInput extends StatelessWidget{
  const TaskInput({super.key});

  Color get backgroundColor => Color.fromRGBO(40, 40, 40, 0.5);
  EdgeInsets get outerPadding => EdgeInsets.all(50);
  EdgeInsets get innerPadding => EdgeInsets.all(40);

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
                  SizedBox(width: 50,),
                  Expanded(
                    flex: 1,
                    child: SizedBox( height: double.infinity, width: 10,
                      child: FilledButton(
                        onPressed: () {},
                        child: Icon(Icons.play_circle, size: 40,)
                    ))
                  ),
              ]),
            )
          )
        )
    );
  }
}