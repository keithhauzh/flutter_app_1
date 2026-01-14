import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  var _email = "";
  var _pass = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
    appBar: AppBar(
      title: Text("Login Screen"),
      backgroundColor: Colors.blue,
    ),
      body: Container(
        width: double.infinity,
        padding: EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("You typed: $_email"),
            SizedBox(height:16.0),
            TextField(
              onChanged: (value) => setState(() {
                _email = value;
              }),
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Enter Email"
              ),
            ),
            SizedBox(height: 16.0),
            TextField(
              onChanged: (value) => setState(() {
                _pass = value;
              }),
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Enter password"
              ),
            ),
            SizedBox(height: 16.0),
            FilledButton(onPressed: () => {},
             child: Text("Login")
             )
          ],
        ) ,
      ),
    );
  }
}
