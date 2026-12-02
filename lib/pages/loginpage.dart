import 'package:flutter/material.dart';

class Loginpage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white, //bg color
      child: Column(
        children: [
          Center(
            child: Text(
              "Login Page",
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: Colors.pink,
              ),
            ),
          ),
          Image.asset(
            "assets/images/Ronaldo body.jpg",
            height: 600,
            width: 450,
            fit: BoxFit.fill,
          ),
        ],
      ),
    );
  }
}
