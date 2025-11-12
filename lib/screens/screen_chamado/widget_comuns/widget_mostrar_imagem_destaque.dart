//
//
//
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

//
//
//---------------------------------------------------------------------------
void mostrarImagemEmDestaque(BuildContext context, String urlImagem) {
  showDialog(
    context: context,
    builder: (_) => Dialog(
      backgroundColor: Colors.white,
      insetPadding: EdgeInsets.all(5),
      child: GestureDetector(
        onTap: () => Navigator.of(context).pop(),
        child: InteractiveViewer(
          child: CachedNetworkImage(
            imageUrl: urlImagem,
            placeholder: (context, url) => Center(child: CircularProgressIndicator()),
            errorWidget: (context, url, error) => Icon(Icons.error, color: Colors.white),
            fit: BoxFit.contain,
          ),
        ),
      ),
    ),
  );
}
