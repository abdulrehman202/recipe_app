import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:recipe_app/View/all_libs.dart';

class IngredientCardPDF extends pw.StatelessWidget {
  Ingredient ingredient;
  IngredientCardPDF({required this.ingredient});

  @override
  pw.Widget build(pw.Context context) {
    return pw.Container(
      margin: const pw.EdgeInsets.only(top: 10,),
      height: 75,
      padding: const pw.EdgeInsets.all(20.0),
      decoration: pw.BoxDecoration(
        color: PdfColor(217,217,217),
        borderRadius:const pw.BorderRadius.all(pw.Radius.circular(10.0))
      ),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        children: [
          pw.SizedBox(
            child: pw.Text(ingredient.name,)),
           pw.Expanded(child: pw.Align(
            alignment: pw.Alignment.centerRight,
            child:  pw.Text( '${ingredient.weight.toString()} g'))),
        ],
      ),
    );
  }
}