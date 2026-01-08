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

/*
  final result = await FilePicker.platform.pickFiles(
    allowMultiple: true,
    allowedExtensions: ['png', 'jpg', 'jpeg'],
    type: FileType.custom,
    withData: true, // Necessário para Web
  );

  if (result != null) {
    Get.find<ControllerChamado>().imagensSelecionadas.addAll(
      result.files.map((file) => ImagemSelecionada(bytes: file.bytes!, nomeArquivo: file.name)),
    );
    print('images');
    Get.find<ControllerChamado>().update(['listaImagensChamado']);
  }
*/

  //final ImagePicker picker = ImagePicker();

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
