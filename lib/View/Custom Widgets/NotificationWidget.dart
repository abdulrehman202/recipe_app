import 'package:flutter/material.dart';
import 'package:recipe_app/Constants/utility.dart';
import 'package:recipe_app/Model/Notification.dart';
import 'package:recipe_app/Model/User.dart';
import 'package:recipe_app/Repository/UserProfile.dart';
import 'package:recipe_app/View/Custom%20Widgets/CustomImageWidget.dart';
import 'package:recipe_app/View/all_libs.dart';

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
                    width: 50,
                    height: 50,
                    child: FutureBuilder(
                      future: getSendersProfileImageURL(notification.from),
                      builder: (context, snapshot) {
                        if(snapshot.connectionState == ConnectionState.waiting)
                        {
                          return const CircularProgressIndicator();
                        }

                        if(snapshot.hasError)
                        {
                          return Container();
                        }

                        return CustomImageWidget(imgUrl: snapshot.data!, cBoxFit: BoxFit.fill,);
                      }
                    )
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

  Future<String> getSendersProfileImageURL(String id) async 
  {
    UserProfile userProfileRepository = UserProfile();
    Either<String, User> res = await userProfileRepository.fetchUser(id);
    String url =  res.fold(ifLeft: (val)=>val, ifRight: (user)=>user.profilePicURL);
    return url;
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Notificationwidget &&
          runtimeType == other.runtimeType &&
          notification.time == other.notification.time; // Compare unique ID/time

  @override
  int get hashCode => notification.time.hashCode;
}