import 'package:chatapp/constants.dart';
import 'package:chatapp/helper/Show_snack_bar.dart';
import 'package:chatapp/pages/Chat_page.dart';
import 'package:chatapp/pages/Register_page.dart';
import 'package:chatapp/widgets/costum_text_field.dart';
import 'package:chatapp/widgets/custom_button.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

class LoginPage extends StatefulWidget {
   LoginPage({super.key});

    static String id = 'LoginPage';

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
   bool isLoading=false;

  GlobalKey<FormState> formKey = GlobalKey();

  String? email;
  String? password;


  @override
  Widget build(BuildContext context) {
    return ModalProgressHUD(
      inAsyncCall: isLoading,
      child: Scaffold(
        backgroundColor: kPrimaryColor,
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Form(
            key: formKey,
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
                CostumFormTextField(
                  hintText: 'Email',
                  onChange: (data){
                    email=data;
                  },
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  CostumFormTextField(
                  hintText: 'Password',
                  onChange: (data){
                    password=data;
                  },
                  ),
                   SizedBox(
                  height: 20,
                ),
                CustomButton(
                  text: 'LogIn',
       
                  onTap: () async{
                    if (formKey.currentState!.validate()) {
                      isLoading=true;
                      setState(() {
                        
                      });
        try{
      
        await loginUser();
         Navigator.pushNamed(context, ChatPage.id);
        } on FirebaseAuthException catch(e)
        {
      if(e.code == 'user-not-found'){
        showSnackBar(context,'user not found');
      }else if(e.code == 'wrong-password'){
       showSnackBar(context,'wrong password');
      }
      
        }catch(e)
        {
      showSnackBar(context, 'there was an error');
        } 
         isLoading=false;
         setState(() {
           
         });     
       
      }else{}
                  } ,
                  ),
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
        ),
      ),
    );
  }

   Future<void> loginUser() async {
     var auth = FirebaseAuth.instance;
     UserCredential user = await auth.signInWithEmailAndPassword(
     email: email! , password: password!);
  }
}



