import 'package:contact/model/contact_model.dart';
import 'package:contact/utils/app_assets.dart';
import 'package:contact/utils/app_colors.dart';
import 'package:contact/widgets/contacts_screen.dart';
import 'package:contact/widgets/default_empty_screen.dart';
import 'package:flutter/material.dart';

import '../widgets/adding_bottom_sheet.dart';


class HomeScreen extends StatefulWidget {
  static const String routeName = 'home_screen';

  HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<ContactModel> contacts = [];

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        leading: Padding(
          padding:  EdgeInsets.only(
            left: width*0.06,
          ),
          child: Image.asset(AppImages.routeLogo),
        ),
        leadingWidth: width*0.3,
      ),
      body: contacts.isEmpty ?
      DefaultEmptyScreen() :
      Padding(
        padding:  EdgeInsets.symmetric(
          horizontal: width*0.04
        ),
        child: ContactsScreen(contacts: contacts,onContactDelete:delete ,),
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Visibility(
            visible: contacts.isEmpty ? false : true,
            child: FloatingActionButton(
              onPressed: (){
                deleteLastContact();
              },
              child: Icon(Icons.delete , color: AppColors.white,),
              backgroundColor: AppColors.red,
            ),
          ),
          SizedBox(height: height*0.009,),
          Visibility(
            visible: contacts.length >= 6 ? false : true,
            child: FloatingActionButton(
              onPressed: (){
                bottomSheet(context);
              },
              child: Icon(Icons.add),
              backgroundColor: AppColors.second,
            ),
          ),

        ],
      ),
    );
  }

  void bottomSheet(BuildContext context){

    showModalBottomSheet(
      isScrollControlled: true,
        context: context,
        builder: (_)=> AddingBottomSheet(
          contacts: contacts ,
          contactAdd: (){setState(() {});},
        )
    );
  }

  void delete(int index){
    contacts.removeAt(index);
    setState(() {

    });
  }

  void deleteLastContact(){
    contacts.removeLast();
    setState(() {

    });
  }
}
