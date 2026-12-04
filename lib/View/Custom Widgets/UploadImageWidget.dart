import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:recipe_app/Constants/app_constants.dart';
import 'package:recipe_app/View/Custom%20Widgets/DefaultProfileImageWidget.dart';
import 'package:recipe_app/View/all_libs.dart';

class UploadImageWidget extends StatefulWidget {
  Function(File?) onImageSelected;
   double picSize;
   String? existingImageUrl;
  UploadImageWidget({super.key, required this.onImageSelected, this.picSize = 125, this.existingImageUrl});

  @override
  State<UploadImageWidget> createState() => _UploadImageWidgetState();
}

class _UploadImageWidgetState extends State<UploadImageWidget> {
  File? profilePicture;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Center(
              child: Stack(
                alignment: Alignment.bottomRight,
                children: [
                  ClipOval(
                    child: SizedBox(
                height: widget.picSize,
                width: widget.picSize,
                      child: profilePicture==null? widget.existingImageUrl!=null?CustomImageWidget(imgUrl: widget.existingImageUrl!, cBoxFit: BoxFit.contain) : Image.asset(
                        BASE_IMG_PATH + PROFILE_IMAGE_ICON,
                        errorBuilder: (ctx, o, st) =>
                            const DefaultProfileImageWidget(),
                      ):Image.file(profilePicture!),
                    ),
                  ),
                  GestureDetector(
                    onTap: ()async
                    {
                      XFile? fileFromGallery = await selectImage();
                      if(fileFromGallery!=null)
                      { setState(() {
                        profilePicture = File(fileFromGallery.path);
                        
                      });
                      }

                      widget.onImageSelected(profilePicture);
                    },
                    child: Container(
                      decoration: BoxDecoration(
                          color: BUTTON_COLOR,
                          borderRadius: BorderRadius.circular(20.0)),
                      margin: const EdgeInsets.only(bottom: 20.0),
                      child: const Icon(
                        Icons.add,
                        color: Colors.white,
                      ),
                    ),
                  )
                ],
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            profilePicture!=null || (widget.existingImageUrl!=null && widget.existingImageUrl!.isNotEmpty)? Center(
              child: GestureDetector(
                onTap: (){
                  setState(() {
                    profilePicture = null;
                    widget.existingImageUrl = null;
                  });
                  widget.onImageSelected(profilePicture);
                },
                child: const Text('Remove Picture', style: TextStyle(color: Colors.red),),
              ),
            ):Container(),
      ],
    );
  }
}