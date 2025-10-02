import 'package:flutter/material.dart';
import 'package:flutter_firebase_auth/firebase_auth_methods.dart';
import 'package:provider/provider.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.read<FirebaseAuthMethods>().user;
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('Wagwan!!', style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Colors.red),),
          SizedBox(height: 25,),
          if (user.phoneNumber == null) Text(user.email!),
          if (user.phoneNumber == null) Text(user.providerData[0].providerId),
          if (user.phoneNumber != null) Text(user.phoneNumber!),
          Text(user.uid),
          SizedBox(height: 30,),
          ElevatedButton(onPressed: () {
            context.read<FirebaseAuthMethods>().signOut(context);
          }, child: Text('Sign out')
          ),
          ElevatedButton(onPressed: () {
            context.read<FirebaseAuthMethods>().deleteAccount(context);
          }, child: Text('Delete Accout'))
        ],
      ),
      
    );
  }
}