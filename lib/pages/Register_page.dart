import 'package:chatapp/widgets/costum_text_field.dart';
import 'package:chatapp/widgets/custom_button.dart';
import 'package:flutter/material.dart';

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: Color(0xff2B475E),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Column(
          children: [
            Spacer(
              flex: 1,
            ),
            Image.asset('assets/images/Screenshot 2026-04-15 172725.png'),
            Text(
              'Scholar Chat',
              style: TextStyle(
                fontSize: 32,
                color: Colors.white,
                fontFamily: 'pacifico',
              ),
              ),
            Spacer(
              flex: 1,
            ),
            Row(
              children: [
                Text(
                  'REGISTER',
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
            CustomButton(text: 'Register',),
             SizedBox(
              height: 10,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'already have an account',
                  style: TextStyle(
                    color: Colors.white,
                  ),
                  ),
                  Text(
                    '  Login',
                    style: TextStyle(
                      color: Color(0xffC7EDE6),
                    ),
                    ),
              ],
            ),
             Spacer(
              flex: 2,
            ),
          ],
        ),
      ),
    );
 
  }
}