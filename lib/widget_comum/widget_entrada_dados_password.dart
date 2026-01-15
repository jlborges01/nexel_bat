
//
//
//----------------------------------------
import 'package:flutter/material.dart';

//
//
//----------------------------------------
class EntradaDadosPassword extends StatefulWidget {
  final TextEditingController controllerPassword;
  final String labelTextParameter;

  const EntradaDadosPassword({
    super.key,
    required this.controllerPassword,
    this.labelTextParameter = '',
  });

  @override
  State<EntradaDadosPassword> createState() => _EntradaDadosPasswordState();
}

//
//
//----------------------------------------
class _EntradaDadosPasswordState extends State<EntradaDadosPassword> {
  bool _obscureText = true;

  @override
  Widget build(BuildContext context) {
    return TextField(
      obscureText: _obscureText,
      controller: widget.controllerPassword,
      style: TextStyle(
        color: Colors.black,
      ),
      decoration: InputDecoration(
        labelText: widget.labelTextParameter,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(10)),
          borderSide: BorderSide(color: const Color.fromARGB(255, 181, 182, 182), width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(10)),
          borderSide: BorderSide(color: const Color.fromARGB(255, 181, 182, 182), width: 1),
        ),
        filled: true,
        fillColor: Colors.white,
        suffixIcon: GestureDetector(
          onTap: () {
            setState(() {
              _obscureText = !_obscureText;
            });
          },
          child: Icon(_obscureText ? Icons.visibility : Icons.visibility_off, color: Colors.black45,),
        ),
      ),
    );
  }
}

