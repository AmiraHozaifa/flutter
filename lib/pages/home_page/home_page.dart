import 'package:flutter/material.dart';
import 'package:poc_app/custom_ui/alfa_primary_btn.dart';
import 'package:poc_app/pages/authentication_page/authentication_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Row(
          children: [
            Icon(
              Icons.person_2_outlined, 
              size: 24,
              color: Colors.blue,
            ),
            SizedBox(width: 16,),
            Expanded(child: Text("Home")),
          ],
        ),
        backgroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AlfaPrimaryBtn(
              btnText: 'View Profile',
              onPressed: () => {} ),
            AlfaPrimaryBtn(
              btnText: 'Edit Profile',
              onPressed: () => {},
            ),
            AlfaPrimaryBtn(
              btnText: 'Log out',
              onPressed: () => {
                clearUserData(),
                 Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => AuthenticationPage()),
        )
              },
            )
          ],
        ),
      ),
    );
  }

  void clearUserData() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString("user_token", '');
  }
}