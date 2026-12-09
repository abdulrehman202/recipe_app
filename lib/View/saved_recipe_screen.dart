import 'package:recipe_app/View/all_libs.dart';

class SavedRecipeScreen extends StatefulWidget {
  String uid;
  SavedRecipeScreen({super.key, required this.uid});

  @override
  State<SavedRecipeScreen> createState() => _SavedRecipeScreenState();
}

class _SavedRecipeScreenState extends State<SavedRecipeScreen> {
  late AsyncMemoizer _memoizer;
  late SavedRecipeProvider provider;

  @override
  Widget build(BuildContext context) {
    _memoizer = AsyncMemoizer();
    return Scaffold(
        appBar: _appBar(context),
        body: ChangeNotifierProvider(
            create: (context) => SavedRecipeProvider(),
            child: Consumer<SavedRecipeProvider>(
                builder: (context, provider, _) =>
                    FutureBuilder(future: _memoizer.runOnce(() async {
                      await provider.fetchRecipes(widget.uid);
                    }), builder: (ctx, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return CustomProgressIndicator(
                          pColor:  BUTTON_COLOR,
                        );
                      }

                      return snapshot.hasError ? Container() : _body(provider);
                    }))));
  }

  Widget _body(SavedRecipeProvider provider) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10.0),
      height: double.infinity,
      child: ListView(
        children: [
          ListView.builder(scrollCacheExtent: const ScrollCacheExtent.viewport(2.0),
              physics: const ScrollPhysics(),
              itemCount: provider.listOfRecipes.length,
              shrinkWrap: true,
              itemBuilder: (context, i) {
                return GestureDetector(
                    onTap: () async {
                      await Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => RecipeViewScreen(
                                    recipe: provider.listOfRecipes[i],
                                    isSAved: true,
                                  )));
                      setState(() {});
                    },
                    child: SavedecipeCard(
                      showTitle: true,
                      recipe: provider.listOfRecipes[i],
                    ));
              }),
        ],
      ),
    );
  }

  PreferredSizeWidget? _appBar(BuildContext context) {
    return AppBar(
      leading: Container(),
      title: Center(
          child: Text(
        'Saved Recipes',
        style: Theme.of(context).textTheme.labelMedium,
      )),
    );
  }
}
