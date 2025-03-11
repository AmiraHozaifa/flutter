import 'package:flutter/material.dart';
import 'package:poc_app/custom_ui/shaded_sheet.dart';
import 'package:poc_app/custom_ui/toggle_button.dart';
import 'package:poc_app/pages/authentication_page/login_form.dart';
import 'package:poc_app/pages/authentication_page/register_form.dart';

class AuthenticationPage extends StatefulWidget {
  const AuthenticationPage({super.key});

  @override
  State<AuthenticationPage> createState() => _AuthenticationPageState();
}

class _AuthenticationPageState extends State<AuthenticationPage> {
  bool isLogin = true;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => { FocusManager.instance.primaryFocus?.unfocus() },
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.max,
          children: [
            SizedBox(
              height: 60,
            ),
            Image.asset('lib/assets/images/login.jpeg'),
            Expanded(
              child: ShadedSheet(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(
                      height: 16,
                    ),
                    Center(
                      child: ToggleButton(
                        options: ["Login", "Sign up"],
                        onSelected: (index) {

                          setState(() {
                            if (index == 0) {
                              isLogin = true;
                            } else {
                              isLogin = false;
                            }
                          });
                        },
                      ),
                    ),
                    SizedBox(
                      height: 16,
                    ),

                    Padding(
                      padding: const EdgeInsets.only(left: 16, right: 16),
                      child: isLogin ? LoginForm() : RegisterForm(),
                    ),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
