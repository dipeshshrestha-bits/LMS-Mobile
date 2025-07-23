import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class EditProfileWidget extends StatelessWidget {
  final String label;
  final String hintText;
  final TextInputType keyboardType;
  const EditProfileWidget({
    super.key,
    required this.label,
    required this.hintText,
    required this.keyboardType,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(  
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [ 
          Text(label,style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold,fontSize: 20),), 
          SizedBox(height: 10), 
          TextFormField(
              keyboardType: keyboardType,
              decoration: InputDecoration(
                hintText: hintText,
                hintStyle: const TextStyle(color: Colors.grey, fontSize: 15),
                contentPadding: const EdgeInsets.symmetric(horizontal: 10),
                filled: true,
                fillColor: Colors.white30,
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(5),
                  borderSide: const BorderSide(width: 1, color: Colors.black),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(5),
                  borderSide: const BorderSide(width: 1, color: Colors.black),
                ),
              ),
              style: const TextStyle(color: Colors.grey),
            ),
        ],
      ),
    );
  }
}
