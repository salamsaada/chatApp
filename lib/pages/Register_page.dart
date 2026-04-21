import 'package:chatapp/constants.dart';
import 'package:chatapp/helper/Show_snack_bar.dart';
import 'package:chatapp/pages/Chat_page.dart';
import 'package:chatapp/pages/logIn_page.dart';
import 'package:chatapp/widgets/costum_text_field.dart';
import 'package:chatapp/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

class RegisterPage extends StatefulWidget {
   RegisterPage({super.key});

  static String id = 'registerPage';

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  String? email;

  String? password;

  bool isLoading=false;

  GlobalKey<FormState> formKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return  ModalProgressHUD(
      inAsyncCall: isLoading,
      child: Scaffold(
        backgroundColor: kPrimaryColor,
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Form(
            key: formKey,
            child: ListView(
              children: [
               SizedBox(height: 75),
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
                SizedBox(height: 75),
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
                CostumFormTextField(
                  onChange: (data){
                     email=data;
                  },
                  hintText: 'Email',
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  CostumFormTextField(
                    onChange: (data){
                      password=data;
                    },
                  hintText: 'Password',
                  ),
                   SizedBox(
                  height: 20,
                ),
                CustomButton(
                  text: 'Register',

                  onTap: () async{
                    if (formKey.currentState!.validate()) {
                      isLoading=true;
                      setState(() {
                        
                      });
        try{
      
        await registerUser();
         Navigator.pushNamed(context, ChatPage.id);
        } on FirebaseAuthException catch(e)
        {
      if(e.code == 'weak-password'){
        showSnackBar(context,'weak password');
      }else if(e.code == 'email-already-in--used'){
       showSnackBar(context,'email already exist');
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
                      'already have an account',
                      style: TextStyle(
                        color: Colors.white,
                      ),
                      ),
                      GestureDetector(
                        onTap:() {
                          Navigator.pop(context);
                        },
                        child: Text(
                          '  Login',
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
  
  Future<void> registerUser() async {
     var auth = FirebaseAuth.instance;
                   UserCredential user = await auth.createUserWithEmailAndPassword(
      email: email! , password: password!);
  }
}