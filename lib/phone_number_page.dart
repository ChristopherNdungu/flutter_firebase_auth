import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';

class PhoneNumberPage extends StatelessWidget {
 PhoneNumberPage({super.key});

  final TextEditingController phoneController = TextEditingController();

  //phone sign in
  Future<void> phoneSignIn(
    BuildContext context,
    String phoneNumber,) async {
      TextEditingController codeController = TextEditingController();

      void showOTPDialog({
  required BuildContext context,
  required TextEditingController codeController,
  required VoidCallback onPressed,
}) {
  showDialog(
    context:context,
    barrierDismissible: false,
    builder: (context) => AlertDialog(title: const Text('Enter OTP'),
    content: Column(mainAxisSize: MainAxisSize.min, children: <Widget>[
      TextField(controller: codeController,)
    ],),
    actions: [
      TextButton(onPressed: onPressed, child: Text('Done'))
    ],
    ));
}

      //For Web
      if (kIsWeb) {
        ConfirmationResult result = 
        await FirebaseAuth.instance.signInWithPhoneNumber(phoneNumber);

        showOTPDialog(
          context: context,
          codeController: codeController,
          onPressed: () async {
            PhoneAuthCredential credential = PhoneAuthProvider.credential(
              verificationId: result.verificationId,
              smsCode: codeController.text.trim() );
              await FirebaseAuth.instance.signInWithCredential(credential);
              Navigator.of(context).pop();
          },
        );
      } else {

      //For Android, IOS
      await FirebaseAuth.instance.verifyPhoneNumber(phoneNumber: phoneNumber,
        verificationCompleted: (PhoneAuthCredential credential) async {
        await FirebaseAuth.instance.signInWithCredential(credential);
      }, verificationFailed: (e) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message!),));
      }, codeSent: ((String verificationId, int? resendToken) async {
        showOTPDialog(
          context: context,
          codeController: codeController,
          onPressed: () async {
            PhoneAuthCredential credential = PhoneAuthProvider.credential(
              verificationId: verificationId,
              smsCode: codeController.text.trim() );
              await FirebaseAuth.instance.signInWithCredential(credential);
              Navigator.of(context).pop();
          },
        );
      }), codeAutoRetrievalTimeout: (String verificationId) {});
      }
    }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        scaffoldBackgroundColor: const Color.fromARGB(0, 32, 31, 31),
      ),
      home: Scaffold(
        body: Column(
          children: [
            SizedBox(height: 30),
            const Text('Enter phone number', style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold)),
            SizedBox(height: 50),
            Center(
              child: TextField(
                
                      controller: phoneController,
                      decoration: InputDecoration(
                        hintText: 'Phone number',
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.zero,
                          borderSide: BorderSide(
                            color: const Color.fromARGB(255, 89, 97, 100),
                          )
                        ),
                        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.zero),
                        constraints: BoxConstraints(maxWidth: 400),
                      ),
                      
                    ),
            ),
                  SizedBox(height: 50,),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                                textStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                                side: BorderSide(color: Color.fromARGB(255, 78, 74, 50)),
                                padding: EdgeInsets.symmetric(horizontal: 65, vertical: 20),
                                backgroundColor: const Color.fromARGB(255, 27, 75, 29),
                                foregroundColor: const Color.fromARGB(255, 206, 193, 193),
                              ),
                    onPressed: () {
                      phoneSignIn(context, phoneController.text);}, child: Text('Next'))
          ],
        ),
        
      ),
    );
  }
}