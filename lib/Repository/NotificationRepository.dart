import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:recipe_app/Model/Notification.dart';
import 'package:recipe_app/Model/Recipe.dart';
import 'package:recipe_app/Model/Review.dart';

abstract class NotificationRepository
{
  followNotification({required String from,required String to,required String name}); //send notification to chef
  saveRecipeNotification({required String from, required String fromName, required Recipe recipe}); //send notification to chef
  commentOnRecipeNotification({required Review review, required String recipeName, required String chefId, required String commenter});
  rateRecipeNotification({required String raterId,required String chefId, required String recipeName, required double rating, required String raterName });
}

class NotificationrepositoryImp implements NotificationRepository 
{
  final _collectionName = 'Notifications';
  FirebaseFirestore db = FirebaseFirestore.instance;

  @override
  followNotification({required String from, required String to, required String name}) async {
    UserNotification notification = UserNotification(to, from, '$name started following you',DateTime.now());

    await db.collection(_collectionName).add(
      notification.toJson()
    );
  }

  @override
  saveRecipeNotification({required String from, required String fromName, required Recipe recipe})async {
    UserNotification notification = UserNotification(recipe.chefId, from, '$fromName saved your recipe ${recipe.name
    }',DateTime.now());

    await db.collection(_collectionName).add(
      notification.toJson()
    );
  }

  @override
  commentOnRecipeNotification({required Review review, required String recipeName, required String chefId, required String commenter})async {
    UserNotification notification = UserNotification(chefId, commenter, '${review.reviewedByName} commented ${review.comment} on your recipe $recipeName',DateTime.now());

    await db.collection(_collectionName).add(
      notification.toJson()
    );
  }

  @override
  rateRecipeNotification({required String raterId, required String chefId, required String recipeName, required double rating, required String raterName})async {
    UserNotification notification = UserNotification(chefId, raterId, 'Your recipe $recipeName got ${rating.round()} stars from $raterName',DateTime.now());

    await db.collection(_collectionName).add(
      notification.toJson()
    );
  }

}