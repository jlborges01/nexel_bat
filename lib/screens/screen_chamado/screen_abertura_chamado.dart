//
//
//
// ignore_for_file: deprecated_member_use
import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:nexel/screens/screen_chamado/controller/controller_chamado.dart';
import 'package:nexel/screens/screen_chamado/method/method_selecionar_imagens_abertura_chamado.dart';
import 'package:nexel/screens/screen_chamado/widget_comuns/widget_container_aguardando_chamado.dart';
import 'package:nexel/utils/variaveis_globais.dart';
import 'package:nexel/widget_comum/widget_boxdecoration_borda_sombra.dart';
import 'package:nexel/widget_comum/widget_custom_elevated_button.dart';
import '../../widget_comum/widget_texto_simples.dart';

double tamanhoFonte = 14.0;

//
//
//------------------------------------------------------------
class ScreenAberturaChamado extends StatelessWidget {
  const ScreenAberturaChamado({super.key});

  //
  //
  //------------------------------------------------------------
  @override
  Widget build(BuildContext context) {
    double margin = MediaQuery.of(context).size.width >= 880 ? 25.0 : 10.0;

    return WillPopScope(
      onWillPop: () async {
        return false;
      },
      child: Scaffold(
        backgroundColor: Globais.corBackgroundScaffold,
        //appBar: appBar(),
        //
        body: SingleChildScrollView(
          child: Column(
            children: [
              appBarPersonalizado(context),
              GetBuilder<ControllerChamado>(
                id: 'aberturaChamado',
                init: ControllerChamado( nomeTelaChamando: 'ScreenAberturaChamado'),
                builder: (ctl) => Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // se estiver gravando o chamado
                    ctl.aguardandoAceite
                        //
                        ? containerAguardandoChamado(context)
                        //
                        : MediaQuery.of(context).size.width < 400
                        ? Expanded(
                            child: Container(
                              margin: EdgeInsets.only(top: 50.0, left: margin, right: margin),
                              child: dadosEntradaNovoChamado(context, ctl),
                            ),
                          )
                        : Container(
                            width: MediaQuery.of(context).size.width < 880
                                ? MediaQuery.of(context).size.width * 0.9
                                : MediaQuery.of(context).size.width * 0.5,
                            margin: EdgeInsets.only(top: 50.0, left: margin, right: margin),
                            padding: const EdgeInsets.all(25.0),
                            decoration: boxDecorationBordaSombra(),
                            child: dadosEntradaNovoChamado(context, ctl),
                          ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  //
  //
  //----------------------------------------------
  Widget dadosEntradaNovoChamado(BuildContext context, ControllerChamado ctl) {
    return ctl.aguardeCarregandoEstrutura
        ? aguardeCarregandoEstrutura()
        : Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [

              //
              TextoSimples(texto: 't_065'.tr, tamanho: 10),
              dropDownDepartamento(),

              //
              TextoSimples(texto: 't_066'.tr, tamanho: 10),
              dropDownWorkcenter(),

              //
              TextoSimples(texto: 't_067'.tr, tamanho: 10),
              dropDownEquipamento(),

              //
              TextoSimples(texto: 't_068'.tr, tamanho: 10),
              dropDownMotivo(),

              //
              TextoSimples(texto: 't_072'.tr, tamanho: 10),
              comentarioAdicional(),

              //
              atendidoPor(context),

              //
              botaoAbrirChamado(context),

              //
              botaoAdicionarImagem(),

              // lista de imagens do chamado
              listaImagensChamado(),
              //
            ],
          );
  }

  //
  //
  //----------------------------------------------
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
  //----------------------------------------------
  Widget aguardeCarregandoEstrutura() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        CircularProgressIndicator(),
        SizedBox(height: 30),
        TextoSimples(texto: 't_138'.tr, tamanho: 20),
      ],
    );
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

  //
  //
  //----------------------------------------------
  Widget dropDownDepartamento() {
    return SizedBox(
      width: double.infinity,
      child: GetBuilder<ControllerChamado>(
        id: 'dropDownDepartamento',
        builder: (ctl) => Container(
          height: 40,
          padding: EdgeInsets.symmetric(horizontal: 15, vertical: 2),
          child: DropdownButton<String>(
            isExpanded: true,
            value: ctl.codRecordDepartamentoSelecionado,
            items: ctl.listaDepartamento,
            onChanged: (String? newValue) {
              ctl.codRecordDepartamentoSelecionado = newValue;
              ctl.update(['dropDownDepartamento']);
              ctl.atualizarListaWorkcenter();
            },
            style: TextStyle(
              color: Colors.black,
              fontSize: tamanhoFonte,
              fontFamily: 'Roboto-Light',
              fontWeight: FontWeight.bold,
            ),
            hint: TextoSimples(texto: 't_190'.tr, tamanho: 12),
            dropdownColor: Colors.white, // 👈 FUNDO DO DROPDOWN
            // Optional hint text
            underline: SizedBox(),
          ),
        ),
      ),
    );
  }

  //
  //
  //----------------------------------------------
  Widget dropDownWorkcenter() {
    return Container(
      margin: EdgeInsets.only(top: 10),
      width: double.infinity,
      child: GetBuilder<ControllerChamado>(
        id: 'dropDownWorkcenter',
        builder: (ctl) => Container(
          width: 300,
          height: 40,
          padding: EdgeInsets.symmetric(horizontal: 15, vertical: 2),
          child: DropdownButton<String>(
            isExpanded: true,
            value: ctl.codRecordWorkcenterSelecionado,
            items: ctl.listaWorkcenter,
            onChanged: (String? newValue) {
              ctl.codRecordWorkcenterSelecionado = newValue;
              ctl.update(['dropDownWorkcenter']);
              ctl.atualizarListaEquipamento();
            },
            style: TextStyle(
              color: Colors.black,
              fontSize: tamanhoFonte,
              fontFamily: 'Roboto-Light',
              fontWeight: FontWeight.bold,
            ),
            hint: TextoSimples(texto: 't_190'.tr, tamanho: 12),
            dropdownColor: Colors.white, // 👈 FUNDO DO DROPDOWN
            // Optional hint text
            underline: SizedBox(),
          ),
        ),
      ),
    );
  }

  //
  //
  //----------------------------------------------
  Widget dropDownEquipamento() {
    return Container(
      margin: EdgeInsets.only(top: 10),
      width: double.infinity,
      child: GetBuilder<ControllerChamado>(
        id: 'dropDownEquipamento',
        builder: (ctl) => Container(
          width: 300,
          height: 40,
          padding: EdgeInsets.symmetric(horizontal: 15, vertical: 2),
          child: DropdownButton<String>(
            isExpanded: true,
            value: ctl.codRecordEquipamentoSelecionado,
            items: ctl.listaEquipamento,
            onChanged: (String? newValue) {
              ctl.codRecordEquipamentoSelecionado = newValue;
              ctl.codRecordMotivoSelecionado = null;
              ctl.update(['dropDownEquipamento']);
              ctl.atualizarListaMotivo();
            },
            style: TextStyle(
              color: Colors.black,
              fontSize: tamanhoFonte,
              fontFamily: 'Roboto-Light',
              fontWeight: FontWeight.bold,
            ),
            hint: TextoSimples(texto: 't_190'.tr, tamanho: 12),
            dropdownColor: Colors.white, // 👈 FUNDO DO DROPDOWN
            // Optional hint text
            underline: SizedBox(),
          ),
        ),
      ),
    );
  }

  //
  //
  //----------------------------------------------
  Widget dropDownMotivo() {
    return Container(
      margin: EdgeInsets.only(top: 10),
      width: double.infinity,
      child: GetBuilder<ControllerChamado>(
        id: 'dropDownMotivo',
        builder: (ctl) => Container(
          width: 300,
          height: 40,
          padding: EdgeInsets.symmetric(horizontal: 15, vertical: 2),
          child: DropdownButton<String>(
            isExpanded: true,
            value: ctl.codRecordMotivoSelecionado,
            items: ctl.listaMotivo,
            onChanged: (String? newValue) {
              ctl.codRecordMotivoSelecionado = newValue;
              ctl.update(['dropDownMotivo']);
              ctl.update();
            },
            style: TextStyle(
              color: Colors.black,
              fontSize: tamanhoFonte,
              fontFamily: 'Roboto-Light',
              fontWeight: FontWeight.bold,
            ),
            hint: TextoSimples(texto: 't_190'.tr, tamanho: 12),
            dropdownColor: Colors.white, // 👈 FUNDO DO DROPDOWN
            // Optional hint text
            underline: SizedBox(),
          ),
        ),
      ),
    );
  }

  //
  //
  //----------------------------------------------
  Widget comentarioAdicional() {
    return Container(
      margin: EdgeInsets.only(top: 10),
      child: GetBuilder<ControllerChamado>(
        id: 'comentarioAdicional',
        builder: (ctl) => TextField(
          controller: ctl.comentarioController,
          keyboardType: TextInputType.multiline,
          maxLines: 5,
          minLines: 1,
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(5),
              borderSide: const BorderSide(color: Colors.grey, width: 0.1),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(5),
              borderSide: const BorderSide(color: Colors.grey, width: 0.2),
            ),
            labelText: 't_072'.tr,
            labelStyle: TextStyle(fontSize: 13),
          ),
        ),
      ),
    );
  }

  //
  //
  //----------------------------------------------
  Widget atendidoPor(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 10),
      child: GetBuilder<ControllerChamado>(
        id: 'nomeUsuarioChamado',
        builder: (ctl) => Row(
          children: [
            //
            TextoSimples(texto: 't_075'.tr, tamanho: 13),
            //
            SizedBox(width: 10),
            //
            iconeAssociarChamadoUsuario(context),
            //
            SizedBox(width: 10),
            //
            TextoSimples(texto: ctl.nomeUsuarioChamado, tamanho: 14, bold: true,),
            //
          ],
        ),
      ),
    );
  }

  //
  //
  //----------------------------------------------
  Widget iconeAssociarChamadoUsuario(BuildContext context) {
    return GestureDetector(
      onTap: () {
        //
        if( Globais.codRecordUserChamado == '' ){
          Get.find<ControllerChamado>().buscarListaUsuariosAbertura(context: context);
        }else{

          AwesomeDialog(
            context: context,
            dialogType: DialogType.question,
            width: 500,
            headerAnimationLoop: false,
            animType: AnimType.rightSlide,
            showCloseIcon: true,
            closeIcon: const Icon(Icons.close_fullscreen_outlined),
            title: '',
            desc: 't_192'.tr,
            onDismissCallback: (type) {},
            btnCancelOnPress: () {
            },
            btnOkOnPress: () {
              Get.find<ControllerChamado>().removerUsuariosAssociadoAoChamado();
            },
            btnCancelText: 't_009'.tr,
            btnOkText: 't_008'.tr,
          ).show();
        }
        //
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
          backgroundColor: Globais.codRecordUserChamado == '' ? Colors.white : Colors.transparent,
          child: Icon(
            Globais.codRecordUserChamado == '' ? Icons.person : Icons.delete_forever,
            color: Globais.codRecordUserChamado == '' ? Color(0xFF0062C3) : Colors.red,
          ),
        ),
      ),
    );
  }

  //
  //
  //----------------------------------------------
  Widget iconeAssociarChamadoGrupo() {
    return GestureDetector(
      onTap: () {
        //
        //
        Get.toNamed('/chamadogrupo')?.then((_) {
          Globais.codRecordUserChamado;
          Globais.codRecordGrupoChamado;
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
  //----------------------------------------------
  Widget botaoAdicionarImagem() {
    return Container(
      margin: EdgeInsets.only(top: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(
            width: 150,
            child: ElevatedButton.icon(
              onPressed: () async{
                await selecionarImagens(ImageSource.camera);
              },
              icon: Icon(Icons.add_a_photo),
              label: Text('t_073'.tr),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white, // 👈 fundo
                foregroundColor: Colors.black, // 👈 texto + ícone
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                  side: const BorderSide(color: Colors.grey), // borda opcional
                ),
              ),            ),
          ),
          SizedBox(
            width: 150,
            child: ElevatedButton.icon(
              onPressed: () async{
                await selecionarImagens(ImageSource.gallery);
              },
              icon: Icon(Icons.file_copy_outlined),
              label: Text('t_073'.tr),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white, // 👈 fundo
                foregroundColor: Colors.black, // 👈 texto + ícone
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                  side: const BorderSide(color: Colors.grey), // borda opcional
                ),
              ),            ),
          )
        ],
      ),
    );
  }

  //
  //
  //----------------------------------------------
  Widget botaoAbrirChamado(BuildContext context) {
    return customElevatedButton(
      funcao: () {
        Get.find<ControllerChamado>().gravarAberturaChamado(context);
      },
      texto: 't_074'.tr,
    );
  }

  //
  //
  //
  Widget appBarPersonalizado(BuildContext context) {
    return Container(
      height: 75,
      decoration: BoxDecoration(
        color: Globais.corAppBar,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2), // cor e opacidade da sombra
            offset: const Offset(0, 4), // deslocamento: 0 no eixo X, 4 no eixo Y (sombra pra baixo)
            blurRadius: 3, // suaviza a sombra
            spreadRadius: 0, // controla o quanto a sombra se espalha
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.only(top: 35.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(width: 15),
            IconButton(
              onPressed: () {
                AwesomeDialog(
                  context: context,
                  dialogType: DialogType.question,
                  width: 500,
                  headerAnimationLoop: false,
                  animType: AnimType.rightSlide,
                  showCloseIcon: true,
                  closeIcon: const Icon(Icons.close_fullscreen_outlined),
                  title: '',
                  desc: 't_189'.tr,
                  onDismissCallback: (type) {},
                  btnCancelOnPress: () {
                  },
                  btnOkOnPress: () {
                    Get.back();
                  },
                  btnCancelText: 't_009'.tr,
                  btnOkText: 't_008'.tr,
                ).show();

              },
              icon: const Icon(Icons.arrow_back),
              color: Colors.white,
            ),
            SizedBox(width: 5),
            TextoSimples(
              texto: 't_063'.tr,
              tamanho: 18,
              cor: Colors.white, //
            ),
          ],
        ),
      ), //
    );
  }

  //
//
//
}
