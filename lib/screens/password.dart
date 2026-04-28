import 'package:flutter/material.dart';

class PasswordField extends StatefulWidget {
TextEditingController controller;
 IconData prefixIcon;
 String hintText;
 String? Function(String?)? validator;
PasswordField({super.key , required this.controller, required this.hintText, required this.prefixIcon, required this.validator});


  @override
  State<PasswordField> createState() => _PasswordFieldState();
}

class _PasswordFieldState extends State<PasswordField> {
  @override
  Widget build(BuildContext context) {
    return  TextFormField(
      obscureText: true,
      controller: widget.controller,
 
              decoration: InputDecoration(
                prefixIcon: Icon(widget.prefixIcon),
                hintText: widget.hintText,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide(
                    color: Colors.red
                  )
                ),
                suffixIcon: IconButton(onPressed: (){}, icon: Icon(Icons.hide_source))
              ),
            validator: widget.validator,
            );
  }
}