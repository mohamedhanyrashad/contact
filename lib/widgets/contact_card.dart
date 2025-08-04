import 'package:contact/utils/app_assets.dart';
import 'package:contact/utils/app_colors.dart';
import 'package:contact/utils/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import '../model/contact_model.dart';
class ContactCard extends StatelessWidget {
  ContactModel contact ;
  Function deleteContactUsingIndex;
   ContactCard({super.key , required this.contact , required this.deleteContactUsingIndex});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;

    return Container(
      decoration: BoxDecoration(
          color: AppColors.second,
          borderRadius: BorderRadius.circular(16)
      ),
      child: Column(
        children: [
          Expanded(
            child: Stack(
              alignment: Alignment.bottomLeft,
              children: [
                contact.imageFile == null ?
                Lottie.asset(AppAnimation.imagePicker) :
                 ClipRRect(
                   borderRadius: BorderRadius.only(
                     topLeft: Radius.circular(16),
                     topRight: Radius.circular(16),
                   ),
                   child: Image.file(contact.imageFile! , fit: BoxFit.fill , width: double.infinity,),
                 ),
                Container(
                  padding: EdgeInsets.all(8),
                  margin: EdgeInsets.all(8),
                  child: Text(contact.userName , style: AppStyles.meduim14primary,),
                  decoration: BoxDecoration(
                    color: AppColors.second,
                    borderRadius: BorderRadius.circular(8)
                  ),
                )
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 8.0),
            child: Row(
              children: [
                Icon(Icons.mail),
                SizedBox(width: width*0.02,),
                Text(
                    contact.email,
                  style: AppStyles.meduim10primary,
                )
              ],
            ),
          ),
          SizedBox(height: height*0.01,),
          Padding(
            padding: const EdgeInsets.only(left: 8.0),
            child: Row(
              children: [
                Icon(Icons.phone),
                SizedBox(width: width*0.02,),
                Text(
                  contact.phone,
                  style: AppStyles.meduim10primary,
                )
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: ElevatedButton.icon(
               style: ElevatedButton.styleFrom(
                   fixedSize: Size(width, height*0.035),
                 backgroundColor: AppColors.red,
                 foregroundColor: AppColors.white,
                 shape: RoundedRectangleBorder(
                   borderRadius: BorderRadius.circular(8)
                 )
               ),
                onPressed: (){
                 deleteContactUsingIndex();
                },
               icon: Icon(Icons.delete),
               label: Text(
                 'Delete',
                 style: AppStyles.meduim10white,
               ),
            ),
          )
        ],
      ),
    );
  }
}
