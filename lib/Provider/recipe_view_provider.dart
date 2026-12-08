import 'package:recipe_app/Repository/NotificationRepository.dart';
import 'package:recipe_app/View/all_libs.dart';

class RecipeViewProvider extends ChangeNotifier {
  bool loading = false;
  bool success = false;
  UserProfile userProfile = UserProfile();
  RecipeRepository recipeRepository = RecipeRepository();
  NotificationrepositoryImp
   notificationRepository = NotificationrepositoryImp();
  String msg = '';
  int selectedPage = 0;
  ScrollController scrollController = ScrollController();
  double scrollPosition = 0.0;
  User? chef;
  User? me;
  String myId = '';
  List<String> mySavedRecipes = [];
  double rating = 0.0;

  RecipeViewProvider() {
    scrollController.addListener(() {
      scrollPosition = scrollController.position.pixels;
    });
  }
  Future<void> fetchUser(String uid) async {
    Either<String, User> chefRes = await userProfile.fetchUser(uid);
    mySavedRecipes.clear();
    mySavedRecipes = await userProfile.getMySavedRecipe();

    myId = await getUserId();
    Either<String, User> meRes = await userProfile.fetchUser(myId);
    chefRes.fold(ifLeft: (value) {
      success = false;
      msg = value;
      throw value;
    }, ifRight: (value) {
      meRes.fold(ifLeft: (ifLeft) {}, ifRight: (myData) => me = myData);
      success = true;
      chef = value;
    });
    notifyListeners();
  }

  Future<void> updateSavedrecipes() async {
    try {
      await userProfile.updateSavedRecipeList(myId, mySavedRecipes);
    } catch (e) 
    {
      //
    }
  }

  rateRecipe(Recipe recipe) async {
      toggleLoader();
      await recipeRepository.rateRecipe(recipe);
      await notificationRepository.rateRecipeNotification(chefId: recipe.chefId, raterId: me!.id, recipeName: recipe.name, raterName: me!.name, rating: rating, );
      toggleLoader();
  }

  followThisChef(String chefId) async {
    try {
      if (chef!.followers.contains(myId)) {
        chef!.followers.remove(myId);
        me!.following.remove(chefId);
      } else {
        chef!.followers.add(myId);
        me!.following.add(chefId);
        await notificationRepository.followNotification(to: chefId, from: myId,name: me!.name);
      }
      
      notifyListeners();
      await userProfile.updateFollowersList(chefId, chef!.followers);
      await userProfile.updateFollowingsList(myId, me!.following);
    } catch (e) {
      //
    }
  }

  addToSavedRecipeList(Recipe recipe) {
    mySavedRecipes.add(recipe.id);
    notificationRepository.saveRecipeNotification(from: me!.id, fromName: me!.name, recipe: recipe,);
    notifyListeners();
  }

  removeFromSavedRecipeList(String id) {
    mySavedRecipes.remove(id);
    notifyListeners();
  }

  changePage(val) {
    selectedPage = val;
    notifyListeners();
  }

  updateRating(double r) {
    rating = r;
    notifyListeners();
  }

  toggleLoader() {
    loading = !loading;
    notifyListeners();
  }
}
