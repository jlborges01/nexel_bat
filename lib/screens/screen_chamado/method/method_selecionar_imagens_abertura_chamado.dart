//
//
//----------------------------------------------
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:nexel/models/model_imagem_selecionada.dart';
import 'package:nexel/screens/screen_chamado/controller/controller_chamado.dart';

//
//
//----------------------------------------------
Future<void> selecionarImagens(ImageSource source) async {

  final XFile? foto = await ImagePicker().pickImage(
    source: source,
    imageQuality: 50, // reduz tamanho da imagem
  );

  if (foto != null) {

    Get.find<ControllerChamado>().imagensSelecionadas.add(
      ImagemSelecionada(bytes: await foto.readAsBytes(), nomeArquivo: foto.name),
    );

    Get.find<ControllerChamado>().update(['listaImagensChamado']);

  }

}



