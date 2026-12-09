import 'package:recipe_app/View/all_libs.dart';

class HomeSreen extends StatefulWidget {
  String uid;
  HomeSreen({super.key, required this.uid});

  @override
  State<HomeSreen> createState() => _HomeSreenState();
}

class _HomeSreenState extends State<HomeSreen> {
  late AsyncMemoizer _memoizer;
  List<String> cList = ['All'];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    cList.addAll( listCategories);
  }

  @override
  Widget build(BuildContext context) {
    _memoizer = AsyncMemoizer();
    return ChangeNotifierProvider(
        create: (context) => HomeScreenProvider(),
        child: Consumer<HomeScreenProvider>(
            builder: (context, provider, _) =>
                FutureBuilder(future: _memoizer.runOnce(() async {
                  await provider.fetchRecipes(widget.uid);
                }), builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.done) {
                    return snapshot.hasError
                        ? Container()
                        : _body(provider);
                  }
                  return CustomProgressIndicator(
                    pColor:  BUTTON_COLOR,
                  );
                })));
  }

  Widget titleRow(HomeScreenProvider provider) {
    return 
        Row(
          children: [
            Wrap(
              direction: Axis.vertical,
              children: [
                FittedBox(
                  child: SizedBox(
                      width: MediaQuery.of(context).size.width * 0.8,
                      child: Text.rich(
                        softWrap: true,
                        TextSpan(
                          children: [
                            TextSpan(
                              text: 'Hello, ',
                              style: Theme.of(context)
                                  .textTheme
                                  .labelSmall!
                                  .copyWith(fontSize: 16),
                            ),
                            TextSpan(
                              text: '${provider.me?.name ?? ''}!',
                              style: Theme.of(context)
                                  .textTheme
                                  .headlineMedium!
                                  .copyWith(color: Colors.black, fontSize: 22.0),
                              // overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      )),
                ),
                Text(
                  'What are you cooking today?',
                  style: Theme.of(context)
                      .textTheme
                      .labelSmall!
                      .copyWith(fontSize: 16),
                )
              ],
            ),
          IconButton(onPressed: () async
          {
             bool? answer = await showDialog(context: context, builder: (ctx)=> AlertDialog(
                    title: const Text('Log out', style: const TextStyle(
                      color: Colors.black
                    ),),

                    content: Column(
                      mainAxisSize: MainAxisSize.min,
                      spacing: 5,
                      children: [
                        FilledButton(onPressed: ()
                        {
                          Navigator.pop(ctx, true);
                        }, child: const Text('Confirm')),
                        TextButton(onPressed: (){
                          
                          Navigator.pop(ctx, false);
                        }, child: const Text('Cancel'))
                      ],
                    ),
                  ));
                  if(answer??false){
                if (context.mounted) {
                  Navigator.pushReplacement(context,
                      MaterialPageRoute(builder: (context) => LoginScreen()));
                }
              }
          }, icon: const Icon(Icons.power_settings_new_outlined))
          ],
        );
  }

  Widget _body(HomeScreenProvider provider) {
    return Container(
      width: double.infinity,
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 5.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          const SizedBox(
            height: 50,
          ),
          titleRow(provider),
          searchRow(provider.listOfRecipes, provider.allChefsDetails),
          categories(provider),
          const Divider(),
          provider.listOfRecipes.isEmpty
              ? const Expanded(child: Column( mainAxisAlignment: MainAxisAlignment.center, children: [NoRecipeWidget()]))
              : Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        provider.viewedRecipes.isEmpty?Container():
                         Container(
                              width: double.infinity,
                              padding: const EdgeInsets.only(top: 10,right: 10,left: 10),
                                margin: const EdgeInsets.only(bottom: 15),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  color: Colors.greenAccent.withValues(alpha: 0.1)
                                ),
                           child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                                  spacing: 10,
                             children: [
                               Text(
                                      'Viewed Recipes',
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelMedium!
                                          .copyWith(
                                              color: Colors.black,
                                              fontSize: 20),
                                    ),
                                    const SizedBox(height: 10,),
                               recipes(provider.viewedRecipes,
                                  provider.me!.savedRecipes),
                             ],
                           ),
                         ),
                            
                            provider.myChefsRecipe.isEmpty
                            ? Container()
                            : Container(
                              width: double.infinity,
                              padding: const EdgeInsets.only(top: 10,right: 10,left: 10),
                                margin: const EdgeInsets.only(bottom: 10),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  color: Colors.blueAccent.withValues(alpha: 0.1)
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  spacing: 10,
                                  children: [
                                    Text(
                                      'From the chefs you follow',
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelMedium!
                                          .copyWith(
                                              color: Colors.black,
                                              fontSize: 20),
                                    ),
                                    const SizedBox(height: 10,),
                            recipes(provider.myChefsRecipe, provider.me!.savedRecipes),
                                  ],
                                )),
                        provider.newRecipes.isEmpty
                            ? Container()
                            : Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                      margin: const EdgeInsets.only(bottom: 10),
                                      child: Text(
                                        'New Recipes',
                                        style: Theme.of(context)
                                            .textTheme
                                            .headlineMedium!
                                            .copyWith(
                                                color: Colors.black,
                                                fontSize: 25),
                                      )),
                                  recentRecipes(provider.newRecipes, provider),
                                ],
                              ),
                        
                              
                      ],
                    ),
                  ),
                ),
        ],
      ),
    );
  }

  Widget searchRow(List<Recipe> list, List<User> usersList) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10),
      height: 50,
      child: GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute( builder: (context)=> SearchScreen(allRecipesList: list, chefsList: usersList,),)),
      child: const SearchFieldButton()),
    );
  }

  Widget categories(HomeScreenProvider provider) {
    return ChipsChoice<int>.single(
      value: provider.selectedCAtegory,
      onChanged: (val) {
        provider.changeCategory(val);
        provider.updateRecipeBasedOnCategory();
      },
      choiceItems: C2Choice.listFrom<int, String>(
        source: cList,
        value: (i, v) => i,
        label: (i, v) => v,
        tooltip: (i, v) => v,
      ),
      choiceStyle: C2ChipStyle.filled(
        foregroundColor:  BUTTON_COLOR,
        color: Colors.white,
        selectedStyle: const C2ChipStyle(
          foregroundColor: Colors.white,
          backgroundColor:  BUTTON_COLOR,
          borderRadius: BorderRadius.all(
            Radius.circular(10),
          ),
        ),
      ),
    );
  }

  Widget recipes( List<Recipe> recipes, List<String> savedRecipes) {
    return recipes.isEmpty
        ? Container()
        : SizedBox(
            height: 300,
            child: ListView.builder(
              scrollCacheExtent: const ScrollCacheExtent.viewport(2.0),
              padding: EdgeInsets.zero,
                shrinkWrap: true,
                itemCount: recipes.length,
                scrollDirection: Axis.horizontal,
                itemBuilder: (ctx, i) {
                  return GestureDetector(
                      onTap: () async {
                        await Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (builder) => RecipeViewScreen(
                                      recipe: recipes[i],
                                      isSAved:
                                          savedRecipes.contains(recipes[i].id),
                                    )));
                        setState(() {});
                      },
                      child: RecipeCard(
                          recipe: recipes[i],
                          saved: savedRecipes.contains(recipes[i].id)));
                }),
          );
  }

  Widget recentRecipes(List<Recipe> recipes, HomeScreenProvider provider) {
    return SizedBox(
      height: 200,
      child: ListView.builder(
        scrollCacheExtent: const ScrollCacheExtent.viewport(2.0),
          padding: EdgeInsets.zero,
          itemCount: recipes.length,
          scrollDirection: Axis.horizontal,
          itemBuilder: (ctx, i) {
            
            int chefIndex = provider.allChefsDetails.indexWhere((c)=>c.id == recipes[i].chefId);
            String chefName = provider.allChefsDetails[chefIndex].name;
            String chefDp = provider.allChefsDetails[chefIndex].profilePicURL;
            return GestureDetector(
                onTap: () async {
                  Recipe rr = recipes[i];

                  await Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (builder) =>
                                  RecipeViewScreen(recipe: rr)))
                      .whenComplete(() async {
                    provider.updateView(rr);
                    await provider.addToViewRecipe();
                  });
                  setState(() {
                    
                  });
                },
                child: RecentRecipeCard(recipe: recipes[i],name: chefName, pic: chefDp));
          }),
    );
  }
}
