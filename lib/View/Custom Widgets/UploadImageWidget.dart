import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:recipe_app/Constants/app_constants.dart';
import 'package:recipe_app/View/Custom%20Widgets/DefaultProfileImageWidget.dart';
import 'package:recipe_app/View/all_libs.dart';

class UploadImageWidget extends StatefulWidget {
  Function(File?) onImageSelected;
  UploadImageWidget({super.key, required this.onImageSelected});

  @override
  State<UploadImageWidget> createState() => _UploadImageWidgetState();
}

class _UploadImageWidgetState extends State<UploadImageWidget> {
  File? profilePicture;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _profilePictureWidget(),
            const SizedBox(
              height: 10,
            ),
            profilePicture!=null? Center(
              child: GestureDetector(
                onTap: (){
                  setState(() {
                    profilePicture = null;
                    
                  });
                  widget.onImageSelected(profilePicture);
                },
                child: const Text('Remove Picture', style: TextStyle(color: Colors.red),),
              ),
            ):Container(),
      ],
    );
  }


  Widget _profilePictureWidget( )
  {
    double picSize = 125;
    return 
            Center(
              child: Stack(
                alignment: Alignment.bottomRight,
                children: [
                  ClipOval(
                    child: SizedBox(
                height: picSize,
                width: picSize,
                      child: profilePicture==null? Image.asset(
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
            );
  }

}