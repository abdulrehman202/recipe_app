import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:recipe_app/Model/Notification.dart';
import 'package:recipe_app/View/Custom%20Widgets/NotificationDateWidget.dart';
import 'package:recipe_app/View/Custom%20Widgets/NotificationWidget.dart';
import 'package:recipe_app/View/all_libs.dart';

class NotificationScreen extends StatefulWidget {
  String uid;
  NotificationScreen({super.key, required this.uid});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 500));
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading:Container(),
        title: const Center(child: Text('Notifications')),
      ),
      body: Container(
        margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: Column(
          children: [
            Expanded(
                child: StreamBuilder(
                    stream: FirebaseFirestore.instance
                        .collection('Notifications')
                        .where('to', isEqualTo: widget.uid)
                        .orderBy('time', descending: true)
                        .snapshots(),
                    builder: ((context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(child: const CircularProgressIndicator());
                      }

                      if (snapshot.hasError) {
                        return const Center(child: Text('Error'));
                      }
                      try {
                        final docs = snapshot.data!.docs;
                        if(docs.isEmpty)
                        {
                          return const Center(child: Text('No Notifications'));
                        }
                        List<UserNotification> notifications = docs
                            .map((doc) =>
                                UserNotification.fromJson(doc.data()))
                            .toList();
                            DateTime currentlyShowingFor = notifications.isNotEmpty?notifications.first.time:DateTime.now();
                            
                        return ListView.builder(
                            shrinkWrap: true,
                            itemCount: notifications.length,
                            itemBuilder: (context, index) {
                              if(notifications[index].time.isBefore(currentlyShowingFor))
                              {
                                currentlyShowingFor = notifications[index].time;
                              }
                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  index == 0 ||notifications[index-1].time.difference(currentlyShowingFor) >= const Duration(days: 1)? NotificationDateWidget(date: currentlyShowingFor):Container(),
                                  Notificationwidget(notification: notifications[index]),
                                ],
                              );
                            });
                      } catch (e) {
                        return Container();
                      }
                    })))
          ],
        ),
      ),
    );
  }
}
