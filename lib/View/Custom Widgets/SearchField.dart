import 'package:recipe_app/View/all_libs.dart';

class SearchField extends StatefulWidget {
  TextEditingController controller;
  Function callback;
  SearchField({super.key, required this.controller, required this.callback});
  
  @override
  State<SearchField> createState() => _SearchFieldState();
}

class _SearchFieldState extends State<SearchField> with TickerProviderStateMixin {
  late AnimationController? _animationController;

  @override
  initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
  }
  @override
  dispose() {
    _animationController?.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    _animationController?.forward();
    return AnimatedBuilder(
      animation: _animationController!,
      builder: (context, child) {
        return Container(
          margin: EdgeInsets.only(right: 20,top: 100 - (100*_animationController!.value)),
          child: TextField(
            autofocus: false,
            controller: widget.controller,
            onChanged: (value) => widget.callback(value),
            decoration: const InputDecoration(
              prefixIcon: Icon(Icons.search),
              hintText: 'Search recipe',
              disabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color:  GREY_LABEL_COLOR),
                  borderRadius: BorderRadius.all(Radius.circular(10))),
              enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color:  GREY_LABEL_COLOR),
                  borderRadius: BorderRadius.all(Radius.circular(10))),
              focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color:  GREY_LABEL_COLOR),
                  borderRadius: BorderRadius.all(Radius.circular(10))),
            ),
          ),
        );
      }
    );
  }
}
