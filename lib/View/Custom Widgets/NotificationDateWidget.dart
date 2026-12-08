import 'package:flutter/material.dart';
import 'package:recipe_app/Constants/utility.dart';

class NotificationDateWidget extends StatelessWidget {
  DateTime date;
  NotificationDateWidget({super.key,required this.date});
  
  
  String _getDate(DateTime dt) {
    String day = dt.day.toString();
    String month = dt.month.getMonthName();
    String year = dt.year.toString();

    return '$month $day, $year';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10),
      child: Text(_getDate(date), style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold),),
    );
  }
}