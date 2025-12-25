import 'package:flutter/material.dart';
import 'package:onlie_food_order/component/textfield.dart';

import '../component/MyButton.dart';

class RegisterPage extends StatefulWidget {
  void Function()? onTap;

  RegisterPage({super.key, required this.onTap});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  @override
  Widget build(BuildContext context) {
    final TextEditingController emailText = TextEditingController();
    final TextEditingController passwordText = TextEditingController();
    final TextEditingController confirmPassword = TextEditingController();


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
                const SizedBox(height: 20),
                MyTextfield(
                  controller: confirmPassword,
                  hintText: "Confirm Password",
                  obsecureText: true,
                ),


                //sign in button
                const SizedBox(height: 20),

                MyButton(text: 'Sign Up', onTap: () {}),
                const SizedBox(height: 20),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Already a memeber?"),
                    GestureDetector(
                      onTap: widget.onTap,
                      child: Text(
                        "Signin here",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
