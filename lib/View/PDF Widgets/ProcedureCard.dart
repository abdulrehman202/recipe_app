import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:recipe_app/View/all_libs.dart';

class ProcedureCardPDF extends pw.StatelessWidget {
  Procedure procedure;
  ProcedureCardPDF({required this.procedure,});

  @override
  pw.Widget build(pw.Context context) {
    return pw.Container(
      margin: const pw.EdgeInsets.only(bottom: 10),
      padding: const pw.EdgeInsets.all(20.0),
      decoration: pw.BoxDecoration(
        color: PdfColor(217,217,217),
        borderRadius:const pw.BorderRadius.all(pw.Radius.circular(10.0))
      ),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.SizedBox(
            height: 40,
            child: pw.Text('Step ${procedure.stepNo}',)),
          pw.Text(procedure.procedure, overflow: pw.TextOverflow.clip, )
        ],
      ),
    );
  }
}