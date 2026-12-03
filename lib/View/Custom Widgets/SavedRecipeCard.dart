import 'package:recipe_app/View/all_libs.dart';

class SavedecipeCard extends StatefulWidget {
  Recipe recipe;
  bool showTitle;
  SavedecipeCard({super.key,this.showTitle = true, required this.recipe});

  @override
  State<SavedecipeCard> createState() => _SavedecipeCardState();
}

class _SavedecipeCardState extends State<SavedecipeCard> with TickerProviderStateMixin {
  late double netRating;
  late AnimationController _animationController;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _animationController = AnimationController(vsync: this, duration: const Duration(milliseconds: 500));
  }
  
  @override
  void dispose() {
    _animationController.dispose();
    // TODO: implement dispose
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    netRating =  getNetRating(widget.recipe.totalRating , widget.recipe.usersWhoRated.length);
    _animationController.forward();
    return AnimatedBuilder(
      animation: _animationController,
      child: Container(
          margin: const EdgeInsets.only(bottom: 10.0),
          height: MediaQuery.of(context).size.height*0.2,
          child: Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.all(Radius.circular(10.0)),
                child: ShaderMask(
                  shaderCallback: (Rect bounds) {
                    return const LinearGradient(
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                      colors: [Colors.black, Colors.transparent],
                      stops: [
                        0.0,
                        1.0,
                      ],
                    ).createShader(bounds);
                  },
                  blendMode: BlendMode.darken,
                  child: SizedBox(
                    width: double.infinity,
                    height: double.infinity,
                    child: CustomImageWidget(imgUrl: widget.recipe.imgUrl),
                  ),
                ),
              ),
              Container(
                alignment: Alignment.bottomLeft,
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                     widget.showTitle? Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Expanded(
                          flex: 3,
                          child: SizedBox()),
                        Expanded(
                          flex: 5,
                          child: Container(
                              alignment: Alignment.bottomLeft,
                              width: MediaQuery.of(context).size.width * 0.8,
                              child: Text(
                                widget.recipe.name,
                                style: Theme.of(context)
                                    .textTheme
                                    .labelSmall!
                                    .copyWith(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16),
                                overflow: TextOverflow.clip,
                              )),
                        ),
                        widget.showTitle? Container(): Expanded(
                          flex: 2,
                          child: Container(
                            width: MediaQuery.of(context).size.width * 0.5,
                            
                            alignment: Alignment.bottomLeft,
                            child: Text(
                              '',
                              style: Theme.of(context)
                                  .textTheme
                                  .labelSmall!
                                  .copyWith(color: Colors.white),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        )
                      ],
                    ):Container(),
                  ],
                ),
              ),
              Align(
                alignment: Alignment.topRight,
                child: Container(
                  margin: const EdgeInsets.all(8.0),
                  width: 60,
                  decoration: const BoxDecoration(
                      color:  BITMOJI_COLOR,
                      borderRadius: BorderRadius.all(Radius.circular(20))),
                  child:  Row(
                    children: [
                      const Icon(
                        Icons.star,
                        color: Colors.yellow,
                      ),
                      Text(netRating.toString().padRight(2,'.0')),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      builder: (context,child) {
        return Opacity(opacity: _animationController.value,child: child!,);
      }
    );
  }
}
