import 'package:firebase/firebase/auth_services.dart';
import 'package:flutter/material.dart';
import 'package:firebase/screens/textfield.dart'; 


class LoginField extends StatelessWidget {
  LoginField({super.key});

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final AuthServices authServices = AuthServices();
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
        
            Container(
              height: 300,
              width: double.infinity,
              decoration: const BoxDecoration(
                color: Colors.deepPurple,
                borderRadius: BorderRadius.only(bottomLeft: Radius.circular(80)),
              ),
              child: const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.lock_person, size: 80, color: Colors.white),
                  SizedBox(height: 10),
                  Text("Welcome Back", 
                    style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)
                  ),
                  Text("Login to your account", 
                    style: TextStyle(color: Colors.white70, fontSize: 16)
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 40),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
               
                    Textfield(
                      controller: _emailController,
                      hintText: "Email Address",
                      prefixIcon: Icons.email_outlined,
                      validator: (value) {
                        if (value == null || !value.contains('@')) return "Enter a valid email";
                        return null;
                      },
                    ),
                    const SizedBox(height: 20),

                 
                    Textfield(
                      controller: _passwordController,
                      hintText: "Password",
                      prefixIcon: Icons.lock_outline,
                      validator: (value) {
                        if (value == null || value.length < 6) return "Password must be 6+ chars";
                        return null;
                      },
                    ),

                    const SizedBox(height: 10),

               
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () {},
                        child: const Text("Forgot Password?", style: TextStyle(color: Colors.deepPurple)),
                      ),
                    ),
                    
                    const SizedBox(height: 30),
                 
                    SizedBox(
                      width: double.infinity,
                      height: 55,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.deepPurple,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                          elevation: 5,
                        ),
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            authServices.login(
                              _emailController.text, 
                              _passwordController.text
                            );
                          }
                        }, 
                        child: const Text("LOGIN", 
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, letterSpacing: 1.2)
                        ),
                      ),
                    ),
                    
                    const SizedBox(height: 20),
                    
                 
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text("Don't have an account?"),
                        TextButton(
                          onPressed: () {
                         
                          },
                          child: const Text("Sign Up", 
                            style: TextStyle(color: Colors.deepPurple, fontWeight: FontWeight.bold)
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}