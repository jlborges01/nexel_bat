

//
//
//
//
import 'dart:io';
import 'dart:convert';
import 'package:image/image.dart' as img;

//
//
//
//
Future<String> reduzirImagemEConverterBase64(File file) async {
  // Lê os bytes originais da imagem
  final imageBytes = await file.readAsBytes();

  // Decodifica a imagem (JPEG, PNG, etc.)
  final image = img.decodeImage(imageBytes);
  if (image == null) {
    throw Exception('Não foi possível decodificar a imagem');
  }

  // Redimensiona para 100x100 pixels
  final resized = img.copyResize(
    image,
    width: 100,
    height: 100,
  );

  // Re-encoda a imagem para PNG (ou JPEG se preferir)
  final resizedBytes = img.encodePng(resized);

  // Converte para Base64
  return base64Encode(resizedBytes);
}