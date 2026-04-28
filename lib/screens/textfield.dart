import 'package:flutter/material.dart';

class Textfield extends StatefulWidget {
 TextEditingController controller;
 IconData prefixIcon;
 String hintText;
 String? Function(String?)? validator;
Textfield({super.key , required this.controller, required this.hintText, required this.prefixIcon, required this.validator});

  @override
  State<Textfield> createState() => _TextfieldState();
}

class _TextfieldState extends State<Textfield> {
  @override
  Widget build(BuildContext context) {
    return   TextFormField(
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
              ),
            validator: widget.validator,
            );
  }
}