import 'package:flutter/material.dart';

class TextActivableButton extends TextButton{
  ButtonStyle? activatedStyle;
  ButtonStyle? deactivatedStyle;

  bool isActivated = false;

  TextActivableButton({required super.onPressed, required super.child, this.activatedStyle, this.deactivatedStyle});

  void setActive(bool flag){
    isActivated = flag;

    if(isActivated){
    }
  }
}