import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:poc_app/blocs/validation_blocs/email_bloc/email_bloc.dart';
import 'package:poc_app/blocs/validation_blocs/pin_bloc/pin_bloc.dart';
// import 'package:poc_app/blocs/user_data_bloc/user_bloc.dart';
import 'package:poc_app/pages/authentication_page/authentication_page.dart';
import 'package:poc_app/pages/home_page/home_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

bool isLoggedIn = false;

Future<void> main() async {
   WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  isLoggedIn = prefs.getString("user_token") != null;

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: MultiBlocProvider(providers: [
        BlocProvider(create: (_) => EmailBloc()),
        BlocProvider(create: (_) => PinBloc()),
      ], child: isLoggedIn ? HomePage() : AuthenticationPage()),
    );
  }
}
