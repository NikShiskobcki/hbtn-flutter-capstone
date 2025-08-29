//task 3: Create DetailScreen with required route setup.
//Pass the selected Contact object to the detail screen via constructor.
//Display full info
import 'package:flutter/material.dart';
import '../models/contact.dart';

class DetailScreen extends StatelessWidget{
  final Contact contact;
  DetailScreen({required this.contact});

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar:AppBar(
        title:Text(contact.name),
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Name: ${contact.name}'), SizedBox(height: 5),
            Text('Email: ${contact.email}'), SizedBox(height: 5),
            Text('Phone: ${contact.phone}'), SizedBox(height: 5),
            Text('Website: ${contact.website}'), SizedBox(height: 5),
          ],
        ),
      ),
    );
  }
}