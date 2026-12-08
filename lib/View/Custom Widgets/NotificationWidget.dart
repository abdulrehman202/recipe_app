import 'package:flutter/material.dart';
import 'package:recipe_app/Constants/utility.dart';
import 'package:recipe_app/Model/Notification.dart';
import 'package:recipe_app/View/Custom%20Widgets/CustomImageWidget.dart';

class Notificationwidget extends StatelessWidget {

  UserNotification notification;

  Notificationwidget({super.key, required this.notification});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Container(
        height: 120,
        padding: const EdgeInsets.all(10.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              margin: const EdgeInsets.only(top: 15.0),
              child: Row(
                spacing: 10,
                children: [
                   ClipOval(
                  child: Container(
                    margin: const EdgeInsets.only(right: 10.0),
                    width: 60,
                    height: 60,
                    child: CustomImageWidget(imgUrl: '', cBoxFit: BoxFit.fill,)
                  ),
                ),
                  Flexible(child: Text(maxLines: 3, notification.content, overflow: TextOverflow.clip,)),
                ],
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text((notification.time).get12hrsTime(), style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w200),  ),
              ],
            )
          ],
        ),
      ),
    );
  }
}