import 'package:chatapp/constants.dart';
import 'package:chatapp/pages/Register_page.dart';
import 'package:chatapp/widgets/costum_text_field.dart';
import 'package:chatapp/widgets/custom_button.dart';
import 'package:flutter/material.dart';

class LoginPage extends StatelessWidget {
   LoginPage({super.key});

  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryColor,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: ListView(
          children: [
            SizedBox(
              height: 75,
            ),

            Image.asset(
              'assets/images/Screenshot 2026-04-15 172725.png',
              height: 100,
              ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Scholar Chat',
                  style: TextStyle(
                    fontSize: 32,
                    color: Colors.white,
                    fontFamily: 'pacifico',
                  ),
                  ),
              ],
            ),
             const SizedBox(
              height: 75,
            ),
          
            Row(
              children: [
                Text(
                  'LOGIN',
                  style: TextStyle(
                    fontSize: 24,
                    color: Colors.white,
                  ),
                  ),
              ],
            ),
            const SizedBox(
              height: 20,
            ),
            CostumTextField(
              hintText: 'Email',
              ),
              SizedBox(
                height: 10,
              ),
              CostumTextField(
              hintText: 'Password',
              ),
               SizedBox(
              height: 20,
            ),
            CustomButton(text: 'LogIn'),
             SizedBox(
              height: 10,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'dont have an account ?',
                  style: TextStyle(
                    color: Colors.white,
                  ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(context, RegisterPage.id);
                    },
                    child: Text(
                      '  Register',
                      style: TextStyle(
                        color: Color(0xffC7EDE6),
                      ),
                      ),
                  ),
              ],
            ),
            
          ],
        ),
      ),
    );
  }
}