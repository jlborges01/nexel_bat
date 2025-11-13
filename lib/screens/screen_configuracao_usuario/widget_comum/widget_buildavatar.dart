


//
//
//
import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:nexel/models/model_usuario.dart';

//
//
//----------------------------------------------
Widget buildAvatar(Usuario user) {
  //
  if (user.profile.toString().isNotEmpty) {
    Uint8List profilePicture = base64Decode(user.profile.toString());
    //
    return Container(
      height: 40,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: Color.fromRGBO(240, 240, 240, 1), // Cor da borda
          width: 1, // Largura da borda
        ),
      ),
      child: CircleAvatar(backgroundImage: MemoryImage(profilePicture)),
    );
    //
  } else {
    //
    return const CircleAvatar(child: Icon(Icons.person));
    //
  }
}
