import 'package:recipe_app/Repository/NotificationRepository.dart';
import 'package:recipe_app/View/all_libs.dart';

class ReviewProvider extends ChangeNotifier {
  List<Review> reviewsList = [];
  bool loading = false;
  ReviewRepository reviewRepository = ReviewRepository();
  NotificationrepositoryImp notificationrepositoryImp = NotificationrepositoryImp();
  bool success = false;
  UserProfile userProfile = UserProfile();
  String myUid = '';
  int saveNo = 0;//Number of users who saved this recipe

  addReviewToList(Review review) {
    reviewsList.add(review);
    notifyListeners();
  }

  toggleLoader() {
    loading = !loading;
    notifyListeners();
  }

  Future<Either<bool, bool>> addReview(Review review, String recipeName, String chefId) async {
    toggleLoader();
    Either<bool, bool> res = await reviewRepository.addReview(review);
    res.fold(ifLeft: (no) {
      success = false;
    }, ifRight: (ok) async {
      addReviewToList(review);
      await notificationrepositoryImp.commentOnRecipeNotification(review: review, recipeName:recipeName, chefId: chefId , commenter: myUid);
      reviewsList.sort((a, b) => b.time.compareTo(a.time));
      success = true;
    });
    toggleLoader();
    return res;
  }

  getReviews(String recipeId) async {
    Either<String, List<Review>> res =
        await reviewRepository.getReviews(recipeId);
    myUid = await getUserId();
    List<User> usersList = await userProfile.getAllUsers();
    
    res.fold(
        ifLeft: (ifLeft) {
          saveNo = 0;
        },
        ifRight: (list) {
          reviewsList.clear();
          saveNo = usersList.where((user) => user.savedRecipes.contains(recipeId)).length;
          reviewsList.addAll(list);
          reviewsList.sort((a, b) => b.time.compareTo(a.time));
        });
  }

  Future<List<String>> getMyNameAndImg() async {
    try {
      String uid = await getUserId();
      List<String> l=[];
      Either<String, User> res = await userProfile.fetchUser(uid);

      res.fold(
          ifLeft: (ifLeft) {
            ['',''];
          },
          ifRight: (u) => l = [u.name, u.profilePicURL]);

      return l;
    } catch (e) {
      return [];
    }
  }
  

  likeReview(int reviewIndex,
  )async {
    Review review = reviewsList[reviewIndex];
    if (review.dislikes.contains(myUid)) {
      review.dislikes.remove(myUid);
    }

    if (review.likes.contains(myUid)) {
      review.likes.remove(myUid);
    } else {
      review.likes.add(myUid);
    }
    reviewsList[reviewIndex] = review;

    notifyListeners();

    await reviewRepository.updateReview(review);
  }

  disLikeReview(int reviewIndex,
  ) async{
    Review review = reviewsList[reviewIndex];
    if (review.likes.contains(myUid)) {
      review.likes.remove(myUid);
    }

    if (review.dislikes.contains(myUid)) {
      review.dislikes.remove(myUid);
    } else {
      review.dislikes.add(myUid);
    }
    reviewsList[reviewIndex] = review;
    notifyListeners();
    await reviewRepository.updateReview(review);


  }
}
