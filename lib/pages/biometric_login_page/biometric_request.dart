import 'package:flutter/material.dart';
import 'package:poc_app/custom_ui/alfa_primary_btn.dart';
import 'package:local_auth/local_auth.dart';
import 'package:poc_app/pages/home_page/home_page.dart';

class BiometricRequestPage extends StatefulWidget {
  const BiometricRequestPage({super.key});

  @override
  State<BiometricRequestPage> createState() => _BiometricRequestPageState();
}

class _BiometricRequestPageState extends State<BiometricRequestPage> {
  final LocalAuthentication _auth = LocalAuthentication();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("Biometric login"),
        backgroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.fingerprint, // Biometric icon
              size: 80,
              color: Colors.blue,
            ),
            SizedBox(height: 16),
            Text(
              "You should add biometric login for extra safety!",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 16),
            AlfaPrimaryBtn(
              btnText: 'Add Biometric Login',
              onPressed: () {
                _authenticate();
              },
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _authenticate() async {
    bool authenticated = await _auth.authenticate(
      localizedReason: 'Please authenticate to access the app',
    );
    if (authenticated) {
      if (!context.mounted) {
        return;
      } else {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => HomePage()),
        );
      }
    } else {}
  }
}
