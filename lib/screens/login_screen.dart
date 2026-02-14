import 'package:crud_project/screens/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();

}

class _LoginScreenState extends State<LoginScreen> {

  final TextEditingController usrcntl=TextEditingController();
  final TextEditingController passcntrl=TextEditingController();
  void shared()async{
    final prfs = await SharedPreferences.getInstance();
    prfs.setString("username", usrcntl.text.trim());
    if(usrcntl.text.isEmpty||passcntrl.text.isEmpty){
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("enter valid data")));
      
    }else{
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_)=>HomeScreen()));
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
     appBar: AppBar(title: Text("LOGIN_PAGE"),
     backgroundColor: const Color.fromARGB(255, 116, 169, 200),),
     body: Padding(padding: EdgeInsets.all(16),
     child: Center( 
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          TextField(
            controller: usrcntl,
            decoration: InputDecoration(
              labelText: "username",
              border: OutlineInputBorder(),
              suffixIcon: Icon(Icons.person)
            ),
          ),
          SizedBox(height: 16,),
          TextField(
            controller: passcntrl,
            decoration: InputDecoration(
              labelText: "password",
              border: OutlineInputBorder(),
            ),
          ),
          SizedBox(height: 16,),
          ElevatedButton(onPressed: shared, child: Text("LOGIN"))
        ],
      ),
     ),),
    );
  }
}