import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(toolbarHeight: 1),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                height: 200,
                width: double.maxFinite,
                child: Image(
                  image: AssetImage("assets/neplearn.png"),
                  fit: BoxFit.fill,
                ),
              ),
              SizedBox(height: 40),
              Container(
                height: 500,
                width: double.maxFinite,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Login To Your Account",
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 20),
                    Text(
                      "Enter your Email",
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                    SizedBox(height: 10),
                    TextFormField(
                      decoration: InputDecoration(
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(5),
                          borderSide: BorderSide(width: 1, color: Colors.black),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(5),
                          borderSide: BorderSide(width: 1, color: Colors.black),
                        ),
                        contentPadding: EdgeInsets.only(top: 12),
                        filled: true,
                        fillColor: Colors.white30,
                        border: InputBorder.none,
                        prefixIcon: Icon(Icons.email, color: Colors.black),
                        hintText: "Enter your Email",
                        hintStyle: TextStyle(color: Colors.grey, fontSize: 15),
                      ),
                      style: TextStyle(color: Colors.grey),
                    ),
                    SizedBox(height: 20),
                    Text(
                      "Enter your Password",
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                    SizedBox(height: 10),
                    TextFormField(
                      decoration: InputDecoration(
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(5),
                          borderSide: BorderSide(width: 1, color: Colors.black),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(5),
                          borderSide: BorderSide(width: 1, color: Colors.grey),
                        ),
                        contentPadding: EdgeInsets.only(top: 12),
                        filled: true,
                        fillColor: Colors.white30,
                        border: InputBorder.none,
                        prefixIcon: Icon(Icons.lock, color: Colors.black),
                        hintText: "Enter your Password",
                        hintStyle: TextStyle(color: Colors.grey),
                      ),
                      style: TextStyle(color: Colors.grey),
                    ),
                    SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [Text("Forget password?")],
                    ),
                    SizedBox(height: 20),
                    Container(
                      height: 50,
                      width: double.maxFinite,
                      decoration: BoxDecoration(
                        color: Colors.indigo,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Center(
                        child: Text(
                          "Login",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Don't have an Account?",
                          style: TextStyle(fontSize: 17),
                        ),
                        Text(
                          "Register here",
                          style: TextStyle(color: Colors.blue, fontSize: 17),
                        ),
                      ],
                    ), 
                    SizedBox(height: 10,),
                    Row(  
                      mainAxisAlignment: MainAxisAlignment.center,
                    children: [ 
                      Text("Or login with",style: TextStyle(fontSize: 20),)
                    ],
                    ), 
                    Container( 
                      height: 50,
                      width: double.maxFinite,
                    
                      child:Row( 
                        children: [ 
                         
                        ],
                      )
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
