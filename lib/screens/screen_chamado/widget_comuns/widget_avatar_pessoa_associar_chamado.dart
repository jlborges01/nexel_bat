


//
//
//-------------------------------------------------------
import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/material.dart';


//
//
//-------------------------------------------------------
Widget buildAvatar(String profile) {
  //
  if (profile.isNotEmpty) {
    Uint8List profilePicture = base64Decode(profile);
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
