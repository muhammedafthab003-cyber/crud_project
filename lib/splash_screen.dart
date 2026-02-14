import 'package:crud_project/screens/login_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';


class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}


class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    splash();
  }
  void splash()async{
    await Future.delayed(Duration(seconds: 5));
   Navigator.pushReplacement(context, MaterialPageRoute(builder: (_)=>LoginScreen()));
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 25, 71, 108),
      body: Center(
        child: Text("Welcome",
        style: TextStyle(
          color: const Color.fromARGB(255, 225, 255, 1),
          fontSize: 50,
          fontWeight: FontWeight.bold,
          fontStyle: FontStyle.italic
        ),
        )

        ),
      );
    
  }
}