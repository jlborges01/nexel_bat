//
//
//
//
import 'dart:io';
import 'package:nexel/comunicacao_api/api_post.dart';
import 'package:nexel/main.dart';
import 'package:image_picker/image_picker.dart';
import 'package:nexel/screens/screen_home/methods/screen_home_reduzir_imagem_profile.dart';

//
//
//
//
Future<void> updateProfilePicture() async {
  //

  final picker = ImagePicker();
  final pickedFile = await picker.pickImage(source: ImageSource.gallery);

  //
  if (pickedFile != null) {
    //
    final file = File(pickedFile.path);

    //===============================================
    // atualiza profile
    //
    // json que será enviado para a API

    //List<int> imageBytes = await file.readAsBytes();
    String imagemBase64 = await reduzirImagemEConverterBase64(file);

    var bodySend = {
      "nomeDevice": usuario.nomeDevice,
      "ipDevice": usuario.ipDevice,
      "usuarioLogin": usuario.codRecord,
      "profile": imagemBase64,
    };

    //
    // monta a url
    String url = '/nexel/usuario/updateprofile';

    String tokenProfile = usuario.token ?? '';

    //
    // aguarda a resposta da API
    await chamarApiPost(bodySend, url, tokenProfile, false);

    usuario.profile = imagemBase64;
  }
}
