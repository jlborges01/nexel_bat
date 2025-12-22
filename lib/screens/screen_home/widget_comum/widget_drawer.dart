//
//
//
//---------------------------------------
import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:nexel/main.dart';
import 'package:nexel/preferences/preferences_limpar.dart';
import 'package:nexel/screens/screen_home/controller/controller_home.dart';
import 'package:nexel/screens/screen_home/widget_comum/widget_popup_alterar_senha_atual_horizontal.dart';
import 'package:get/get.dart';
import 'package:nexel/screens/screen_home/widget_comum/widget_popup_alterar_senha_atual_vertical.dart';
import 'package:nexel/widget_comum/widget_texto_simples.dart';

//
//
//
//---------------------------------------
Widget buildDrawer(BuildContext context) {
  return Drawer(
    child: GetBuilder<ControllerHome>(
      id: 'drawer',
      builder: (ctl) => Column(
        children: [
          UserAccountsDrawerHeader(
            accountName: Text(usuario.nomeUsuario ?? ''),
            accountEmail: Text(''),
            currentAccountPicture: GestureDetector(
              onTap: () async {
                await ctl.updateProfilePicture();
                //profilePicture = base64Decode(usuario.profile.toString());
              }, //_updateProfilePicture,
              child: CircleAvatar(
                backgroundImage: ctl.profilePicture != null
                    ? MemoryImage(ctl.profilePicture!)
                    : AssetImage('') as ImageProvider,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 20.0),
            child: Row(
              children: [
                TextoSimples(texto: '${usuario.codFabrica}', tamanho: 14),
                SizedBox(width: 6),
                TextoSimples(texto: '-', tamanho: 14),
                SizedBox(width: 6),
                TextoSimples(texto: '${usuario.desFabrica}', tamanho: 14),
              ],
            ),
          ),
          Divider(thickness: 1),
          Expanded(
            child: ListView(
              children: [
                ListTile(
                  leading: Icon(Icons.lock),
                  title: Text("t_035".tr),
                  onTap: () {
                    if( MediaQuery.of(context).size.width > 880 ){
                      popupAtualizarSenhaUsuarioAtual(context);
                    }else{
                      popupAtualizarSenhaUsuarioAtualVertical(context);
                    }
                  }, //
                ),

                ListTile(
                  leading: Icon(Icons.dns_outlined),
                  title: Text("Trocar servidor"),
                  onTap: () {
                    AwesomeDialog(
                      context: context,
                      dialogType: DialogType.question,
                      width: 500,
                      headerAnimationLoop: false,
                      animType: AnimType.rightSlide,
                      showCloseIcon: true,
                      closeIcon: const Icon(Icons.close_fullscreen_outlined),
                      title: '',
                      desc: 'realmente deseja trocar o servidor de comunicação?'.tr,
                      onDismissCallback: (type) {},
                      btnCancelOnPress: () {
                        print('cancelar');
                      },
                      btnOkOnPress: () async {
                        await limparPreferences();
                        Get.offNamed('/servidor');
                      },
                      btnCancelText: 't_009'.tr,
                      btnOkText: 't_008'.tr,
                    ).show();
                  },
                ),

                ListTile(
                  leading: Icon(Icons.exit_to_app),
                  title: Text("Logout"),
                  onTap: () {
                    Get.back();
                    ctl.logout();
                  },
                ),
              ],
            ),
          ),
          Divider(height: 1),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              'Versão: ${ctl.versaoAtual}',
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ),
        ],
      ),
    ),
  );
}
