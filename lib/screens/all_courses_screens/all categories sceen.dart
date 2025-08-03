import 'package:flutter/material.dart';

class  AllCatgoriesScreen extends StatelessWidget {
  final int categoryId; 
  final String? categoryTitle; 
  final String? subtitle;
  const  AllCatgoriesScreen({super.key, required this.categoryId, required this.categoryTitle, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Scaffold( 
      appBar: AppBar(title: Text("Courses for $categoryTitle"),), 
      body: Text( "Showing Category for category Id:$categoryId"),      
    );
  }
}