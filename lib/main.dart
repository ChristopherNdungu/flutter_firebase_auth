import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_firebase_auth/firebase_auth_methods.dart';
import 'package:flutter_firebase_auth/firebase_options.dart';
import 'package:flutter_firebase_auth/home_page.dart';
import 'package:flutter_firebase_auth/signup_page.dart';
import 'package:flutter_firebase_auth/verify_email_page.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<FirebaseAuthMethods>(
          create: (_) => FirebaseAuthMethods()
          ),
          StreamProvider(create: (context) => context.read<FirebaseAuthMethods>().authState , initialData: null)
      ],
      child: MaterialApp(
        title: 'Authentication with flutter',
        theme: ThemeData.dark().copyWith(
          scaffoldBackgroundColor: Color.fromRGBO(24, 24, 32, 1),
        ),
        home: StreamBuilder(
          stream: FirebaseAuth.instance.authStateChanges(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const LinearProgressIndicator();
            }
            if (snapshot.hasData) {
              final user = FirebaseAuth.instance.currentUser!;
      
              if (user.emailVerified) {
                return const HomePage();
              } else {
                return const VerifyEmailPage();
              }
              
            }
            return const SignupPage();
          }
        ),
      ),
    );
  }
}