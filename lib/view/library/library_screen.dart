import 'package:flutter/material.dart';
import 'package:lms_mobile/constant/app_color.dart';

class LibraryScreen extends StatelessWidget {
  const LibraryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text("Library"),backgroundColor:AppColor.primary));
  }
}
