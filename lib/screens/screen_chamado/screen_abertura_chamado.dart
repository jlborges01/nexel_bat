//
//
//
// ignore_for_file: deprecated_member_use
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexel/models/model_imagem_selecionada.dart';
import 'package:nexel/screens/screen_chamado/controller/controller_abertura_chamado.dart';
import 'package:nexel/utils/variaveis_globais.dart';
import 'package:nexel/widget_comum/widget_comun.dart';

//
//
//
class ScreenAberturaChamado extends StatefulWidget {
  const ScreenAberturaChamado({super.key});

  @override
  State<ScreenAberturaChamado> createState() => _ScreenAberturaChamadoState();
}

//
//
//
class _ScreenAberturaChamadoState extends State<ScreenAberturaChamado> {
  //
  double tamanhoFonte = 14.0;
  //
  //
  @override
  void initState() {
    super.initState();
    Globais.codRecordGrupoChamado = '';
    Globais.codRecordUserChamado = '';
    //carregarListaEstrutura();
  }

  //
  //
  //
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //
      backgroundColor: Colors.white,
      //
      appBar: appBar(),
      //
      body: GetBuilder<ControllerAberturaChamado>(
        init: ControllerAberturaChamado(),
        builder: (ctl) => Padding(
          padding: const EdgeInsets.only(top: 20.0, left: 15.0, right: 15.0),
          child: Center(
            child: ctl.aguardeGravandoChamado
                ? aguardeGravandoChamado()
                : ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 400),
                    child: ListView(
                      children: [
                        //
                        dropDownDepartamento(),

                        //
                        SizedBox(height: 10),

                        //
                        dropDownWorkcenter(),

                        //
                        SizedBox(height: 10),

                        //
                        dropDownEquipamento(),

                        //
                        SizedBox(height: 10),

                        //
                        dropDownMotivo(),

                        //
                        SizedBox(height: 10),

                        //
                        comentarioAdicional(),

                        //
                        SizedBox(height: 10),

                        //
                        atendidoPor(),

                        //
                        SizedBox(height: 10),

                        //
                        botaoAdicionarImagem(),

                        // lista de imagens do chamado
                        if (ctl.imagensSelecionadas.isNotEmpty) listaImagensChamado(),

                        //
                        SizedBox(height: 10),

                        //
                        botaoAbrirChamado(),
                      ],
                    ),
                  ),
          ),
        ),
      ),
    );
  }

  //
  //
  //
  Widget aguardeGravandoChamado() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.save, size: 50, color: Colors.green),
        SizedBox(height: 30),
        TextoSimples(texto: 't_116'.tr, tamanho: 20),
      ],
    );
  }

  //
  //
  //
  Widget listaImagensChamado() {
    return GetBuilder<ControllerAberturaChamado>(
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
                        ctl.update();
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

  //
  //
  //
  SizedBox dropDownDepartamento() {
    return SizedBox(
      width: double.infinity,
      child: GetBuilder<ControllerAberturaChamado>(
        builder: (ctl) => Container(
          width: 300,
          height: 40,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey, width: 1),
            borderRadius: BorderRadius.circular(5),
          ),
          padding: EdgeInsets.symmetric(horizontal: 15, vertical: 2),
          child: DropdownButton<String>(
            isExpanded: true,
            value: ctl.codRecordDepartamentoSelecionado,
            items: ctl.listaDepartamento,
            onChanged: (String? newValue) {
              ctl.codRecordDepartamentoSelecionado = newValue;
              ctl.atualizarListaWorkcenter();
            },
            style: TextStyle(
              color: Colors.black,
              fontSize: tamanhoFonte,
              fontFamily: 'Roboto-Light',
            ),
            hint: TextoSimples(texto: 't_065'.tr, tamanho: tamanhoFonte), // Optional hint text
            underline: SizedBox(),
          ),
        ),
      ),
    );
  }

  //
  //
  //
  SizedBox dropDownWorkcenter() {
    return SizedBox(
      width: double.infinity,
      child: GetBuilder<ControllerAberturaChamado>(
        builder: (ctl) => Container(
          width: 300,
          height: 40,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey, width: 1),
            borderRadius: BorderRadius.circular(5),
          ),
          padding: EdgeInsets.symmetric(horizontal: 15, vertical: 2),
          child: DropdownButton<String>(
            isExpanded: true,
            value: ctl.codRecordWorkcenterSelecionado,
            items: ctl.listaWorkcenter,
            onChanged: (String? newValue) {
              ctl.codRecordWorkcenterSelecionado = newValue;
              ctl.atualizarListaEquipamento();
            },
            style: TextStyle(
              color: Colors.black,
              fontSize: tamanhoFonte,
              fontFamily: 'Roboto-Light',
            ),
            hint: TextoSimples(texto: 't_066'.tr, tamanho: tamanhoFonte), // Optional hint text
            underline: SizedBox(),
          ),
        ),
      ),
    );
  }

  //
  //
  //
  SizedBox dropDownEquipamento() {
    return SizedBox(
      width: double.infinity,
      child: GetBuilder<ControllerAberturaChamado>(
        builder: (ctl) => Container(
          width: 300,
          height: 40,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey, width: 1),
            borderRadius: BorderRadius.circular(5),
          ),
          padding: EdgeInsets.symmetric(horizontal: 15, vertical: 2),
          child: DropdownButton<String>(
            isExpanded: true,
            value: ctl.codRecordEquipamentoSelecionado,
            items: ctl.listaEquipamento,
            onChanged: (String? newValue) {
              ctl.codRecordEquipamentoSelecionado = newValue;
              ctl.codRecordMotivoSelecionado = null;
              ctl.atualizarListaMotivo();
            },
            style: TextStyle(
              color: Colors.black,
              fontSize: tamanhoFonte,
              fontFamily: 'Roboto-Light',
            ),
            hint: TextoSimples(texto: 't_067'.tr, tamanho: tamanhoFonte), // Optional hint text
            underline: SizedBox(),
          ),
        ),
      ),
    );
  }

  //
  //
  //
  SizedBox dropDownMotivo() {
    return SizedBox(
      width: double.infinity,
      child: GetBuilder<ControllerAberturaChamado>(
        builder: (ctl) => Container(
          width: 300,
          height: 40,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey, width: 1),
            borderRadius: BorderRadius.circular(5),
          ),
          padding: EdgeInsets.symmetric(horizontal: 15, vertical: 2),
          child: DropdownButton<String>(
            isExpanded: true,
            value: ctl.codRecordMotivoSelecionado,
            items: ctl.listaMotivo,
            onChanged: (String? newValue) {
              ctl.codRecordMotivoSelecionado = newValue;
              ctl.update();
            },
            style: TextStyle(
              color: Colors.black,
              fontSize: tamanhoFonte,
              fontFamily: 'Roboto-Light',
            ),
            hint: TextoSimples(texto: 't_068'.tr, tamanho: tamanhoFonte), // Optional hint text
            underline: SizedBox(),
          ),
        ),
      ),
    );
  }

  //
  //
  //
  Widget comentarioAdicional() {
    return GetBuilder<ControllerAberturaChamado>(
      builder: (ctl) => TextField(
        controller: ctl.comentarioController,
        keyboardType: TextInputType.multiline,
        maxLines: 5,
        minLines: 1,
        decoration: InputDecoration(
          border: OutlineInputBorder(),
          labelText: 't_072'.tr,
          labelStyle: TextStyle(fontSize: 13),
        ),
      ),
    );
  }

  //
  //
  //
  Row atendidoPor() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        //
        TextoSimples(texto: 't_075'.tr, tamanho: 13),
        //
        iconeAssociarChamadoUsuario(),
        //
        iconeAssociarChamadoGrupo(),
        //
        SizedBox(width: 15),
        //
      ],
    );
  }

  //
  //
  //
  GestureDetector iconeAssociarChamadoUsuario() {
    return GestureDetector(
      onTap: () {
        //
        Get.toNamed('/chamadopessoa')?.then((_) {
          setState(() {
            Globais.codRecordUserChamado;
            Globais.codRecordGrupoChamado;
          });
        });
      },
      child: Container(
        height: 40,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: Color.fromRGBO(240, 240, 240, 1), // Cor da borda
            width: 1, // Largura da borda
          ),
        ),
        child: CircleAvatar(
          backgroundColor: Globais.codRecordUserChamado == '' ? Colors.white : Colors.green,
          child: Icon(
            Icons.person,
            color: Globais.codRecordUserChamado == '' ? Color(0xFF0062C3) : Colors.white,
          ),
        ),
      ),
    );
  }

  //
  //
  //
  GestureDetector iconeAssociarChamadoGrupo() {
    return GestureDetector(
      onTap: () {
        //
        //
        Get.toNamed('/chamadogrupo')?.then((_) {
          setState(() {
            Globais.codRecordUserChamado;
            Globais.codRecordGrupoChamado;
          });
        });
      },
      child: Container(
        height: 40,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: Color.fromRGBO(240, 240, 240, 1), // Cor da borda
            width: 1, // Largura da borda
          ),
        ),
        child: CircleAvatar(
          backgroundColor: Globais.codRecordGrupoChamado == '' ? Colors.white : Colors.green,
          child: Icon(
            Icons.groups,
            color: Globais.codRecordGrupoChamado == '' ? Color(0xFF0062C3) : Colors.white,
          ),
        ),
      ),
    );
  }

  //
  //
  //
  Widget botaoAdicionarImagem() {
    return ElevatedButton.icon(
      onPressed: _selecionarImagens,
      icon: Icon(Icons.add_a_photo),
      label: Text('t_073'.tr),
    );
  }

  //
  //
  //
  Future<void> _selecionarImagens() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.image,
      allowMultiple: true,
      withData: true, // Necessário para Web
    );

    if (result != null) {
      Get.find<ControllerAberturaChamado>().imagensSelecionadas.addAll(
        result.files.map((file) => ImagemSelecionada(bytes: file.bytes!, nomeArquivo: file.name)),
      );
      Get.find<ControllerAberturaChamado>().update();
    }
  }

  //
  //
  //
  Widget botaoAbrirChamado() {
    return ElevatedButton(
      onPressed: () {
        Get.find<ControllerAberturaChamado>().gravarAberturaChamado(context);
      },
      style: ButtonStyle(
        shape: WidgetStateProperty.all<RoundedRectangleBorder>(
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0)),
        ),
        backgroundColor: WidgetStateProperty.all(const Color(0xFF0062C3)),
        foregroundColor: WidgetStateProperty.all(const Color.fromARGB(255, 255, 255, 255)),
      ),
      child: Text('t_074'.tr, style: TextStyle(fontSize: 16)),
    );
  }

  //
  //
  //
  AppBar appBar() {
    return AppBar(
      title: TextoSimples(texto: 't_063'.tr, tamanho: 16, cor: Colors.white),
      backgroundColor: const Color(0xFF0062C3),
      iconTheme: IconThemeData(color: Colors.white),
    );
  }

  //
  //
  //
}
