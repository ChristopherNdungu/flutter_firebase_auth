import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_firebase_auth/login_page.dart';

class SignupPage extends StatefulWidget {
 const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final TextEditingController nameController = TextEditingController();

  final TextEditingController emailController = TextEditingController();

  final TextEditingController passwordController = TextEditingController();

  final formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  Future<void> createUserWithEmailAndPassword() async {
    try {
      final UserCredential = await FirebaseAuth.instance.createUserWithEmailAndPassword(email: emailController.text.trim(), password: passwordController.text.trim());
    print(UserCredential);
    await sendEmailVerification(context);
    } on FirebaseAuthException catch (e) {
      print(e.message);
    }
    
  }

  // Email Verification
  Future<void> sendEmailVerification(BuildContext context) async {
    try {
      final user = FirebaseAuth.instance.currentUser;
      await user!.sendEmailVerification();
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Verification email sent'),));
    } on FirebaseAuthException catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message.toString()),));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              Image.asset('assets/images/signin_balls.png'),
              Center(child: const Text('Signup', style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),)),
              SizedBox(height: 60,),
              TextField(
                controller: nameController,
                decoration: InputDecoration(constraints: BoxConstraints(maxWidth: 400),hintText: 'Enter your name'),
                ),
                SizedBox(height: 30,),
                TextField(
                controller: emailController,
                decoration: InputDecoration(constraints: BoxConstraints(maxWidth: 400),hintText: 'Enter your email'),
                ),
                SizedBox(height: 30,),
                TextField(
                controller: passwordController,
                decoration: InputDecoration(constraints: BoxConstraints(maxWidth: 400),hintText: 'Enter your password'),
                ),
                SizedBox(height: 40,),
                ElevatedButton(onPressed: () async {
                  await createUserWithEmailAndPassword();
                }, child: Text('Sign up')),
                SizedBox(height: 45,),
                TextButton(onPressed: () {Navigator.of(context).push(MaterialPageRoute(builder: (context) {return LoginPage();}));}, child: Text('Login User?')),
            ],
          ),
        ),
      ),
    );
  }
}