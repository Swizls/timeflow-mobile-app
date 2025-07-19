import 'package:flutter/material.dart';

class TimeHelper {
  static String DayTimeToString(DateTime date){
    return "${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}";
  }
  static String DurationToString(Duration date){
    return "${date.inHours.toString().padLeft(2, '0')}:${(date.inMinutes % 60).toString().padLeft(2, '0')}";
  }

  static String DateToString(DateTime date){
    return "${date.day.toString().padLeft(2, '0')}.${date.month.toString().padLeft(2, '0')}.${date.year.toString().padLeft(2, '0')}";
 }
}