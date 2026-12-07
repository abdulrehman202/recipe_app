import 'package:recipe_app/Model/Notification.dart';
import 'package:recipe_app/View/all_libs.dart';

class UserProfile {

  String collectionName= 'Users';
  FirebaseFirestore db = FirebaseFirestore.instance;

  Future<Either<String, String>> setupUser(User user) async { 
    try {
      await db.collection(collectionName).doc(user.id).set(user.toJson()); 
      return const Right('ok');
    } on FirebaseException catch (e) {
      return Left(e.message ?? 'Error!');
    }
  }

  Future<Either<String, String>> updateUserDetails(User user) async { 
    try {
      await db.collection(collectionName).doc(user.id).update(user.toJson()); 
      return const Right('ok');
    } on FirebaseException catch (e) {
      return Left(e.message ?? 'Error!');
    }
  }

  Future<Either<String, User>> fetchUser(String uid) async { 
    try {
      DocumentSnapshot documentSnapshot = await db.collection(collectionName).doc(uid).get();
      Map<String, dynamic> data = documentSnapshot.data() as Map<String, dynamic>;
      User user = User.fromJson(data);
      return Right(user);
    } on FirebaseException catch (e) {
      return Left(e.message ?? 'Error!');
    }
  }

  Future<List<User>> getAllUsers() async { 
    try {
      List<User> usersList = [];
      QuerySnapshot<Map<String, dynamic>> res = await db
          .collection(collectionName)
          .get();

      for(int i = 0;i<res.docs.length;i++)
      {
        User user =
            User.fromJson(res.docs [i].data());
        usersList.add(user);
      }    
      return usersList;
    } on FirebaseException catch (_) {
      return [];
    }
  }
  
  Future<Either<String, String>> updateViewRecipeList(String uid, List<String> ids) async { 
    try {
      await db.collection(collectionName).doc(uid).update({'viewedRecipes':ids});
      return const Right('ok');
    } on FirebaseException catch (e) {
      return Left(e.message ?? 'Error!');
    }


  }

  

  Future<List< String>> getMySavedRecipe() async { 
    try {
      List<String> list = [];
      String myId = await getUserId();
      DocumentSnapshot documentSnapshot =  await db.collection(collectionName).doc(myId).get();
      Map<String, dynamic> data = documentSnapshot.data() as Map<String, dynamic>;
      User user = User.fromJson(data);
      list.addAll(user.savedRecipes);
      return list;
    } on FirebaseException {
      return [];
    }

    
  }

  Future<void> updateSavedRecipeList(String uid, List<String>ids)
  async {
    try{
    await db.collection(collectionName).doc(uid).update({'savedRecipes':ids});
    }
    catch(e) {
      //do nothing
    }
  }

  Future<void> updateFollowersList(String uid, List<String>ids)
  async {
    try{
    await db.collection(collectionName).doc(uid).update({'followers':ids});
    }
    catch(e) {
      //do nothing
    }
  }

  Future<void> updateFollowingsList(String uid, List<String>ids)
  async {
    try{
    await db.collection(collectionName).doc(uid).update({'following':ids});
    }
    catch(e) {
      //do nothing
    }
  }

  Future<Either<String, List<UserNotification>>> getNotifications() async {
    try {
      
    String myId = await getUserId();
      List<UserNotification> notificationsList = [];
      QuerySnapshot<Map<String, dynamic>> res = await db
          .collection('Notifications')
          .where('to', isEqualTo: myId)
          .get();

      for(int i = 0;i<res.docs.length;i++)
      {
        UserNotification notification =
            UserNotification.fromJson(res.docs [i].data());
        notificationsList.add(notification);
      }    
      return Right(notificationsList);
    } on FirebaseException catch (e) {
      return Left(e.message ?? 'Error!');
    }
  }
}
