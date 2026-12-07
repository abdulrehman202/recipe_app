import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:recipe_app/Model/Notification.dart';
import 'package:recipe_app/Model/Recipe.dart';

abstract class NotificationRepository
{
  followNotification({required String from,required String to,required String name}); //send notification to chef
}

class NotificationrepositoryImp implements NotificationRepository 
{
  final _collectionName = 'Notifications';
  FirebaseFirestore db = FirebaseFirestore.instance;

  @override
  followNotification({required String from, required String to, required String name}) async {
    UserNotification notification = UserNotification(to, from, '$name started following you');

    await db.collection(_collectionName).add(
      notification.toJson()
    );
  }

}