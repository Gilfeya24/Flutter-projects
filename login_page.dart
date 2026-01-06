import 'package:flutter/material.dart';
import 'package:whatapp/controller.dart';
import 'package:whatapp/home_page.dart';
//import 'package:whatapp/home_page.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 60),

              // Instagram logo text
              const Text(
                'Whatsapp',
                style: TextStyle(
                  fontFamily: 'Cookie', // Add font in pubspec.yaml
                  fontSize: 50,
            
                ),
              ),

              const SizedBox(height: 40),

              // Username field
              TextField(
                controller: idContoller,
                decoration: InputDecoration(
                  hintText: 'Phonenumber,email/username',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  filled: true,
                  fillColor: Colors.grey[200],
                ),
              ),

              const SizedBox(height: 16),

              // Password field
              TextField(
                controller: passContoller,
                obscureText: true,
                decoration: InputDecoration(
                  hintText: 'Password',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),

                  suffixIcon: IconButton(
                    icon: Icon(
                     Icons.visibility_off ,
                       ),
                      onPressed: () {},
                  ),

                  filled: true,
                  fillColor: Colors.grey[200],
                ),
              ),

              const SizedBox(height: 24),

              // Login button
              ElevatedButton(
                onPressed: () {
                  if (Login().logic(idContoller.text.trim(), 
                  passContoller.text.trim())) {
                    Navigator.push(
                      context, MaterialPageRoute(builder: (context)=> HomePage() ));
                    
                  }
                  else{
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Username or Password is incorrect!'),
                        duration: Duration(seconds: 4),
                      ),
                    );
                  }
                  // Add login logic
                },
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                  backgroundColor: Colors.teal,
                ),
                child: const Text('Log In'),
              ),

              const SizedBox(height: 16),

              // OR Divider
              /*Row(
                children: const [
                  Expanded(child: Divider()),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8),
                    child: Text('OR'),
                  ),
                  Expanded(child: Divider()),
                ],
              ),*/

              const SizedBox(height: 16),

              // Signup prompt
             /* Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("Don't have an account?"),
                  TextButton(
                    onPressed: () {
                      // Navigate to signup
                    },
                    child: const Text('Sign Up'),
                  ),
                ],
              ),*/

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
