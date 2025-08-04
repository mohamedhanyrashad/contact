import 'package:contact/model/contact_model.dart';
import 'package:flutter/material.dart';

import 'contact_card.dart';
class ContactsScreen extends StatelessWidget {
  List<ContactModel> contacts ;
  Function onContactDelete ;
   ContactsScreen({super.key , required this.contacts , required this.onContactDelete});


  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return  GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: width*0.04,
          mainAxisSpacing: height*0.02,
          childAspectRatio: 0.6
      ),
      itemBuilder: (context , index) {
        return ContactCard(contact: contacts[index],
          deleteContactUsingIndex:(){
            onContactDelete(index);
          },
        );
      },
      itemCount: contacts.length,
    );
  }
}
