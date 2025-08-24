import 'package:flutter/material.dart';
import 'package:lms_mobile/core/constant/app_color.dart';

class LiveSessions extends StatelessWidget {
  const LiveSessions({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.bodyColor,
      appBar: AppBar(
        backgroundColor: AppColor.bodyColor,
        title: Text(
          "Live Sessions",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
        ),
        centerTitle: true,
      ),
      body: SafeArea(child: Column(children: [
          
        ],
      )),
    );
  }
}
