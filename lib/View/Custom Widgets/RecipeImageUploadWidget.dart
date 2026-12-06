import 'dart:io';
import 'package:recipe_app/View/all_libs.dart';

class RecipeUploadImageWidget extends StatefulWidget {
  Function(File?) onImageSelected;
  String? existingImageUrl;
  RecipeUploadImageWidget(
      {super.key, required this.onImageSelected, this.existingImageUrl});

  @override
  State<RecipeUploadImageWidget> createState() =>
      _RecipeUploadImageWidgetState();
}

class _RecipeUploadImageWidgetState extends State<RecipeUploadImageWidget> {
  File? profilePicture;

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.bottomRight,
      children: [
        ShaderMask(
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
            height: 200,
            width: double.infinity,
            child: widget.existingImageUrl != null
                ? CustomImageWidget(
                    imgUrl: widget.existingImageUrl!, cBoxFit: BoxFit.fill)
                : profilePicture==null? Image.asset(
                      BASE_IMG_PATH + MICKEY_MOUSE_DP,
                      fit: BoxFit.fill,
                    ): Image.file(profilePicture!,
                    errorBuilder: (ctx, o, st) => Image.asset(
                          BASE_IMG_PATH + MICKEY_MOUSE_DP,
                          fit: BoxFit.fill,
                        ),fit: BoxFit.fill),
          ),
        ),
        GestureDetector( 
          onTap: () async {
            XFile? fileFromGallery = await selectImage();
            if (fileFromGallery != null) {
              setState(() {
                profilePicture = File(fileFromGallery.path);
              });
            }
            if(widget.existingImageUrl != null){
              widget.existingImageUrl = null;
            }
            widget.onImageSelected(profilePicture);
          },
          child: Container(
            margin: const EdgeInsets.only(right: 10, bottom: 10),
            child: const Icon(
              Icons.edit,
              color: Colors.white,
            ),
          ),
        )
      ],
    );
  }
}
