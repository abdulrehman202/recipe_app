import 'package:recipe_app/View/all_libs.dart';

class CustomTextField extends StatelessWidget {
  String lbl;
  TextInputType textInputType;
  TextEditingController? controller;
  bool hideLsbel;
  FocusNode? focusNode;
  GlobalKey? formKey;
  
  CustomTextField({super.key, required this.lbl, this.textInputType = TextInputType.name, this.controller, this.hideLsbel = false,this.focusNode, this.formKey});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 5),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          hideLsbel?Container(): Padding(
            padding: const EdgeInsets.symmetric(vertical: 5),
            child: Text(
              lbl,
              style: Theme.of(context).textTheme.labelMedium,
            ),
          ),
          TextFormField(
            
            validator: (value) {
              if (value == null || value.isEmpty) {
                    return 'Field cannot be null';
                  }
                  return null; // Input is valid
                },
            textCapitalization: TextCapitalization.words,
            focusNode: focusNode,
            controller: controller,
            obscureText: textInputType == TextInputType.visiblePassword,
          keyboardType: textInputType,
            decoration: InputDecoration(
              
              hintText: lbl,
              enabledBorder:  const OutlineInputBorder(
                    borderSide: BorderSide(color: GREY_LABEL_COLOR),
                  borderRadius: BorderRadius.all(Radius.circular(10))),
              focusedBorder: const OutlineInputBorder(
                    borderSide: BorderSide(color: GREY_LABEL_COLOR),
                  borderRadius: BorderRadius.all(Radius.circular(10))),
              
            ),
          ),
        ],
      ),
    );
  }
}