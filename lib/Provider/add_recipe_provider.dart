import 'package:recipe_app/View/all_libs.dart';

class AddRecipeProvider extends ChangeNotifier 
{
  List<Ingredient> ingredientsList = [];
  List<Procedure> procedureList = [];
  int selectedPage = 0;
  ScrollController scrollController = ScrollController();
  RecipeRepository recipeRepository = RecipeRepository();
  bool loading = false;
  int catIndex = -1;
  
  switchPage(int val){
    selectedPage = val;
    scrollController.jumpTo(0);
    notifyListeners();
  }

  toggleLoader()
  {
    loading = !loading;
    notifyListeners();
  }

  changeCategory(int c)
  {
    catIndex = c;
    notifyListeners()
    ;
  }

  addIngredient(Ingredient ingredient) async
  {
    ingredientsList.add(ingredient);
    notifyListeners();
  }

  addProcedure(Procedure procedure)
  {
    procedureList.add(procedure);
    notifyListeners();
  }

  Future<Either<String, String>> addRecipe(Recipe recipe, File? recipegImg) async
  {
    toggleLoader();

    
    Either<String, String> res = await recipeRepository.addRecipe(recipe);
    res.fold(ifLeft: (value){},ifRight: (recipeId)async{
      recipe.id = recipeId;
    await uploadRecipePic(recipe, recipegImg);
    });
    toggleLoader();
    return  res;
  } 

  Future<bool> updateRecipe(Recipe recipe, File? recipegImg) async
  {
    toggleLoader();
    Either<String, bool> res = await recipeRepository.updateRecipe(recipe);
    toggleLoader();
    return await res.fold(ifLeft: (value)=>false,ifRight: (ok)async
    {
      if(recipegImg!=null)
      {
        await uploadRecipePic(recipe, recipegImg);
      }
      return true;
    });
  } 

  uploadRecipePic(Recipe recipe, File? file)async
  {
    FileService fileService = FileService(RECIPE_IMAGE_DIR, recipe.id); 
    String publicUrl = await fileService.uploadFile(file)??'';
    recipe.imgUrl = publicUrl;
    await recipeRepository.updateRecipe(recipe);
  }

  getRecipe() async
  { await recipeRepository.getRecipes();
  }
}