import 'package:recipe_app/View/all_libs.dart';

class RecipeCard extends StatefulWidget {
  
  Recipe recipe;
  bool saved;
  RecipeCard({super.key, required this.recipe, this.saved = false}); 

  @override
  State<RecipeCard> createState() => _RecipeCardState();
}

class _RecipeCardState extends State<RecipeCard> with TickerProviderStateMixin {
  late double? netRating;
  late AnimationController _animationController;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _animationController = AnimationController(vsync: this, duration: const Duration(milliseconds: 1200));
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    netRating =  getNetRating(widget.recipe.totalRating , widget.recipe.usersWhoRated.length);
    return AnimatedBuilder(
      animation: _animationController,
      child: Container(
          margin: const EdgeInsets.only(right: 20),
          width: 150,
          child: Stack(
            children: [
              Align(
                alignment: Alignment.bottomCenter,
                child: Container(
                  margin: const EdgeInsets.only(bottom: 50),
                  decoration: BoxDecoration(
                      color:  RECIPE_CARD_COLOR,
                      borderRadius: BorderRadius.circular(20)),
                  height: 175,
                  width: double.infinity,
                  child: Container(
                    margin: const EdgeInsets.only(top: 20),
                    padding: const EdgeInsets.all(12.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                            child: Text(
                          widget.recipe.name,
                          style: Theme.of(context)
                              .textTheme
                              .labelMedium!
                              .copyWith(fontSize: 16),
                          overflow: TextOverflow.clip,
                          textAlign: TextAlign.center,
                        )),
                        SizedBox(
                          height: 50,
                          child: Align(
                            alignment: Alignment.bottomLeft,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Wrap(
                                  direction: Axis.vertical,
                                  children: [
                                    Text('Time',
                                        style: Theme.of(context)
                                            .textTheme
                                            .headlineSmall!
                                            .copyWith(color: Colors.black)),
                                    SizedBox(
                                        width: 70,
                                        child: Text(
                                          '${widget.recipe.duration} min',
                                          overflow: TextOverflow.ellipsis,
                                        ))
                                  ],
                                ),
                                ClipOval(
                                    child: Container(
                                        padding: const EdgeInsets.all(7.0),
                                        color: Colors.white70,
                                        child: GestureDetector(
                                            onTap: () {},
                                            child:
                                               widget.saved? const Icon(Icons.bookmark, color:  YELLOW_LABEL_COLOR,): const  Icon(Icons.bookmark_border))))
                              ],
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                ),
              ),
              Align(
                alignment: Alignment.topCenter,
                child: ClipOval(
                  child: Container(
                    height: 100,
                    width: 100,
                    child: CustomImageWidget(imgUrl: widget.recipe.imgUrl),
                  ),
                ),
              ),
              Align(
                alignment: Alignment.topRight,
                child: Container(
                  margin: const EdgeInsets.only(top: 65, right: 10),
                  width: 60,
                  decoration: const BoxDecoration(
                      color:  BITMOJI_COLOR,
                      borderRadius: BorderRadius.all(Radius.circular(20))),
                  child: Row(
                    children: [
                      const Icon(Icons.star),
                      Text((netRating).toString().padRight(2,'.0')),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      builder: (context,child) {
        return Opacity(
          opacity: _animationController.value,
          child: child,);
      }
    );
  }
}
