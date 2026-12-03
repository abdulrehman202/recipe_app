import 'package:recipe_app/View/all_libs.dart';

class FilterButton extends StatefulWidget {
  Widget descendants;
  FilterButton({super.key, required this.descendants});

  @override
  State<FilterButton> createState() => _FilterButtonState();
}

class _FilterButtonState extends State<FilterButton> with TickerProviderStateMixin {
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
                  width: 40,
                  height: 40,
                  margin: EdgeInsets.only(right: 20 - (10*_animationController!.value)),
                  decoration: BoxDecoration(
                      color:  BUTTON_COLOR,
                      borderRadius: BorderRadius.circular(10)),
                  child: widget.descendants);
      }
    );
  }
}