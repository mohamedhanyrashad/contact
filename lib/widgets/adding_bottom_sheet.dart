import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lottie/lottie.dart';
import 'package:permission_handler/permission_handler.dart';
import '../model/contact_model.dart';
import '../utils/app_assets.dart';
import '../utils/app_colors.dart';
import '../utils/app_styles.dart';
import 'custom_text_field.dart';
class AddingBottomSheet extends StatefulWidget {
  List<ContactModel> contacts;
  VoidCallback contactAdd ;

  AddingBottomSheet({super.key , required this.contacts , required this.contactAdd});

  @override
  State<AddingBottomSheet> createState() => _AddingBottomSheetState();
}

class _AddingBottomSheetState extends State<AddingBottomSheet> {
  TextEditingController userNameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  var formKey = GlobalKey<FormState>();
  File? image;


  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;

    String userName = 'User Name';
    String userEmail = 'User Email';
    String userPhone = 'User Phone';

    String email;
    String phone;
    return Padding(
      padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom
      ),
      child: Container(
        decoration: BoxDecoration(
            borderRadius: BorderRadius.only(
                topRight: Radius.circular(40), topLeft: Radius.circular(40)
            ),
            color: AppColors.primary
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(
              vertical: width * 0.04,
              horizontal: height*0.02
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Expanded(
                    flex: 4,
                    child: Container(
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(28),
                          border: Border.all(color: AppColors.second)
                      ),
                      child: image == null ?
                      GestureDetector(
                          onTap: () async{
                           File? tempImage = await galleryPicker();
                           if(tempImage != null ){
                             image = tempImage;
                           }
                           setState(() {

                           });
                          },
                          child: Lottie.asset(AppAnimation.imagePicker)) :
                       ClipRRect(
                         borderRadius: BorderRadius.circular(28),
                       child: Image.file(image! , fit: BoxFit.fill,),
                       ),
                    ),
                  ),
                  Expanded(
                    flex: 6,
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: width*0.05),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ValueListenableBuilder(
                              valueListenable: userNameController,
                              builder: (context , value , child)=> Text(
                                value.text.isEmpty ?
                                userName : value.text,
                                style: AppStyles.meduim16second,
                              ),
                          ),
                          Divider(color: AppColors.second,),
                          ValueListenableBuilder(
                            valueListenable: emailController,
                            builder: (context , value , child)=> Text(
                              value.text.isEmpty ?
                              userEmail : value.text,
                              style: AppStyles.meduim16second,
                            ),
                          ),
                          Divider(color: AppColors.second,),
                          ValueListenableBuilder(
                            valueListenable: phoneController,
                            builder: (context , value , child)=> Text(
                              value.text.isEmpty ?
                              userPhone : value.text,
                              style: AppStyles.meduim16second,
                            ),
                          ),
                          Divider(color: AppColors.second,),
                        ],
                      ),
                    ),
                  )
                ],
              ),
              SizedBox(height: height*0.01,),
              Form(
                key: formKey,
                  child: Column(
                    children: [
                      CustomTextField(
                        controller: userNameController,
                        hintText: 'Enter User Name',
                        validator: (value){
                          if (value == null || value.isEmpty) {
                            return 'Please enter user name';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: height*0.009,),
                      CustomTextField(
                        controller: emailController,
                        hintText: 'Enter User Email',
                        validator: (value){
                          if (value == null || value.isEmpty) {
                            return 'Please enter user email';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: height*0.009,),
                      CustomTextField(
                        controller: phoneController,
                        hintText: 'Enter User Phone',
                        validator: (value){
                          if (value == null || value.isEmpty) {
                            return 'Please enter user phone';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: height*0.019,),
                      ElevatedButton(
                          style: ElevatedButton.styleFrom(
                              fixedSize: Size(width, height*0.06),
                              backgroundColor: AppColors.second,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16)
                              )
                          ),
                          onPressed: (){
                            addContact();
                          },
                          child: Text(
                            'Enter user',
                            style: AppStyles.regular20primary,
                          )
                      )
                    ],
                  )
              )

            ],
          ),
        ),
      ),
    );
  }
  void addContact (){
    if(formKey.currentState!.validate()){
      widget.contacts.add(
        ContactModel(
            userName: userNameController.text ,
            email: emailController.text,
            phone: phoneController.text,
          imageFile: image
        )
      );
      widget.contactAdd();
      Navigator.pop(context);
     }
    setState(() {

    });
  }


  Future<File?> galleryPicker() async{
    PermissionStatus status ;
    if(Platform.isAndroid){
      var androidInfo = await DeviceInfoPlugin().androidInfo;
      if(androidInfo.version.sdkInt <= 32){
        status = await Permission.storage.request();
      }else{
        status = await Permission.photos.request();
      }
    }else{
      status = await Permission.photos.request();
    }

    if(status.isGranted){
      var image = await ImagePicker().pickImage(source: ImageSource.gallery);
      if(image != null){
        return File(image.path);
      }
      return null;
    }

    return null;
  }
}

