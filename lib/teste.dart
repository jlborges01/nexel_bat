// Copyright 2013 The Flutter Authors
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

// ignore_for_file: public_member_api_docs

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:nexel/models/model_imagem_selecionada.dart';
import 'package:nexel/screens/screen_chamado/controller/controller_chamado.dart';



//
//
//
//
class Teste extends StatelessWidget {
  const Teste({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Image Picker Demo',
      home: MyHomePage(title: 'Teste de imagens - Camera e arquivo'),
    );
  }
}


//
//
//
//
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, this.title});

  final String? title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

  final ImagePicker _picker = ImagePicker();
  final List<ImagemSelecionada> imagensSelecionadas = [];

  //
  //
  Future<void> _abrirCamera(ImageSource source) async {

    final XFile? foto = await _picker.pickImage(
      source: source,
      imageQuality: 50, // reduz tamanho da imagem
    );

    if (foto != null) {

      Get.find<ControllerChamado>().imagensSelecionadas.add(
        ImagemSelecionada(bytes: await foto.readAsBytes(), nomeArquivo: foto.name),
      );

    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Abrir Câmera')),
      body: GetBuilder<ControllerChamado>(
        init: ControllerChamado(nomeTelaChamando: 'teste'),
        builder: (ctl) => Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
        
            listaImagensChamado(),
        
            const SizedBox(height: 20),
        
            Row(
              children: [
                ElevatedButton(
                  onPressed: () async {
                    print('abrir camera');
                    await _abrirCamera(ImageSource.camera);
                    print('voltou da camera');
                    ctl.update(['listaImagensChamado']);
                    print('atualizou a lista');
                  },
                  child: const Text('Tirar Foto'),
                ),
                ElevatedButton(
                  onPressed: () async {
                    print('abrir camera');
                    await _abrirCamera(ImageSource.gallery);
                    print('voltou da camera');
                    ctl.update(['listaImagensChamado']);
                    print('atualizou a lista');
                  },
                  child: const Text('Escolher arquivo'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

}



//
//
//----------------------------------------------
Widget listaImagensChamado() {
  return GetBuilder<ControllerChamado>(
    id: 'listaImagensChamado',
    builder: (ctl) => SizedBox(
      height: 100,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: ctl.imagensSelecionadas.length,
        separatorBuilder: (_, _) => SizedBox(width: 10),
        itemBuilder: (context, index) {
          return Stack(
            children: [
              Card(
                elevation: 2,
                child: Image.memory(
                  ctl.imagensSelecionadas[index].bytes,
                  width: 80,
                  height: 80,
                  fit: BoxFit.cover,
                ),
              ),
              Positioned(
                right: 5,
                top: 5,
                child: CircleAvatar(
                  backgroundColor: Colors.red,
                  radius: 10,
                  child: InkWell(
                    onTap: () {
                      ctl.imagensSelecionadas.removeAt(index);
                      ctl.update(['listaImagensChamado']);
                    },
                    child: Icon(Icons.delete, color: Colors.white, size: 18),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    ),
  );
}

