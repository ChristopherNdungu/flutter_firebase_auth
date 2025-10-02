import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_firebase_auth/firebase_auth_methods.dart';
import 'package:flutter_firebase_auth/phone_number_page.dart';
import 'package:flutter_svg/svg.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController emailController = TextEditingController();

  final TextEditingController passwordController = TextEditingController();

  final formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  Future<void> loginUserWithEmailAndPassword() async {
    try {
      final UserCredential = await FirebaseAuth.instance
          .signInWithEmailAndPassword(
            email: emailController.text.trim(),
            password: passwordController.text.trim(),
          );
      print(UserCredential);
    } on FirebaseAuthException catch (e) {
      final snackBar = SnackBar(content: Text(e.message.toString()));
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        brightness: Brightness.dark,
        //scaffoldBackgroundColor: const Color.fromARGB(0, 37, 31, 31),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            textStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            side: BorderSide(color: Color.fromARGB(255, 78, 74, 50)),
            padding: EdgeInsets.symmetric(horizontal: 65, vertical: 20),
            backgroundColor: Color.fromRGBO(1, 1, 1, 255),
            foregroundColor: const Color.fromARGB(255, 206, 193, 193),
          ),
        ),
      ),
      home: Scaffold(
        body: SingleChildScrollView(
          child: Center(
            child: Column(
              children: [
                SizedBox(height: 50),

                Center(
                  child: const Text(
                    'Log in to My.App',
                    style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                  ),
                ),
                SizedBox(height: 45),
                ElevatedButton.icon(
                  onPressed: () {
                    FirebaseAuthMethods().signInWithGoogle(context);
                  },
                  icon: SvgPicture.asset  (
                    'assets/svgs/g_logo.svg',
                    width: 25,
                    colorFilter: ColorFilter.mode(
                      Colors.white,
                      BlendMode.srcIn,
                    ),
                  ),
                  label: Text(
                    'Continue with Google',
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                ),
                
                SizedBox(height: 19),
                
                SizedBox(height: 5),
                ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) {
                          return PhoneNumberPage();
                        },
                      ),
                    );
                  },
                  child: Text('Continue with phone number', style: TextStyle(fontSize: 18 ,fontWeight: FontWeight.bold),),
                ),
                SizedBox(height: 30),
                Divider(
                  color: Color.fromARGB(255, 78, 74, 50),
                  indent: 80,
                  endIndent: 80,
                ),
                SizedBox(height: 20),
                Text('Enter your email'),
                SizedBox(height: 5),
                TextField(
                  decoration: InputDecoration(
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.zero,
                      borderSide: BorderSide(
                        color: const Color.fromARGB(255, 89, 97, 100),
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.zero,
                    ),
                    constraints: BoxConstraints(maxWidth: 400),
                  ),
                ),
                SizedBox(height: 30),
                Text('Enter your password'),
                SizedBox(height: 5),
                TextField(
                  controller: passwordController,
                  decoration: InputDecoration(
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.zero,
                      borderSide: BorderSide(
                        color: const Color.fromARGB(255, 89, 97, 100),
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.zero,
                    ),
                    constraints: BoxConstraints(maxWidth: 400),
                  ),
                ),
                SizedBox(height: 60),

                ElevatedButton(
                  onPressed: () async {
                    await loginUserWithEmailAndPassword();
                  },
                  child: Text('Log in'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
