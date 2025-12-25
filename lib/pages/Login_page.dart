import 'package:flutter/material.dart';
import 'package:onlie_food_order/component/textfield.dart';

import '../component/MyButton.dart';
import 'home_page.dart';

class LoginPage extends StatefulWidget {

  void Function()? onTap;

  LoginPage({super.key, required this.onTap});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  @override
  Widget build(BuildContext context) {
    final TextEditingController emailText = TextEditingController();
    final TextEditingController passwordText = TextEditingController();
    
    void login(){
      
      //
      
      Navigator.push(context, MaterialPageRoute(builder: (context) => HomePage()));
    }

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                //logo
                Icon(
                  Icons.lock,
                  size: 80,
                  color: Theme.of(context).colorScheme.inversePrimary,
                ),

                //slogan
                Text("Food Delivery App"),

                // email textfierld
                MyTextfield(
                  controller: emailText,
                  hintText: "Enter your Email",
                  obsecureText: false,
                ),

                const SizedBox(height: 20),
                MyTextfield(
                  controller: passwordText,
                  hintText: "Enter your Password",
                  obsecureText: true,
                ),


                //password textfield

                //sign in button
                const SizedBox(height: 20),

                MyButton(text: 'Sign In', onTap: login),
                const SizedBox(height: 20),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Not a member?"),
                    GestureDetector(
                      onTap: widget.onTap,
                      child: Text(
                        "Register Now",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),

                //not a memebre register now text
              ],
            ),
          ),
        ),
      ),
    );
  }
}
