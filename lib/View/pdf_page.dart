import 'package:recipe_app/Model/Recipe.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:recipe_app/View/PDF Widgets/IngredientCard.dart';
import 'package:recipe_app/View/PDF%20Widgets/ProcedureCard.dart';

class PDFPage extends pw.StatelessWidget {
  Recipe recipe;
  PDFPage({required this.recipe});

  @override
  pw.Widget build(pw.Context context) {
    return pw.Container(
      margin: const pw.EdgeInsets.symmetric(horizontal: 20),
      child: pw.Column(
          mainAxisSize: pw.MainAxisSize.min,
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Text(
              recipe.name,
              style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 30),
            ),
            pw.SizedBox(height: 15),
            pw.Text(
              'Ingredients',
              style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 20),
            ),
            pw.SizedBox(height: 10),
            pw.ListView.builder(
              itemCount: recipe.ingredients.length,
              itemBuilder: (context, index) => pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Text(recipe.ingredients[index].name),
                  pw.Text('${recipe.ingredients[index].weight} g'),
                ],
              ),
            ),
            pw.SizedBox(height: 15),
            pw.Text(
              'Procedure',
              style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 20),
            ),
            pw.SizedBox(height: 10),
            pw.ListView.builder(
              itemCount: recipe.procedure.length,
              itemBuilder: (context, index) => 
              pw.Row(
                children: [
                  pw.Text('${recipe.procedure[index].stepNo.toString()}. '),
                  pw.Text(recipe.procedure[index].procedure),
                ],
              ),
            ),
          ]),
    );
  }
}
