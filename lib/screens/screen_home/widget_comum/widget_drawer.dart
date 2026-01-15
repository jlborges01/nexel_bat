//
//
//
//---------------------------------------
import 'package:flutter/material.dart';
import 'package:nexel/main.dart';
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
    backgroundColor: Colors.white,
    child: GetBuilder<ControllerHome>(
      id: 'drawer',
      builder: (ctl) => Column(
        children: [
          UserAccountsDrawerHeader(
            accountName: Text(usuario.nomeUsuario ?? '',style: TextStyle(color: Colors.black),),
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
                TextoSimples(texto: '${usuario.codFabrica}', tamanho: 14,cor: Colors.black,),
                SizedBox(width: 6),
                TextoSimples(texto: '-', tamanho: 14),
                SizedBox(width: 6),
                TextoSimples(texto: '${usuario.desFabrica}', tamanho: 14,cor: Colors.black,),
              ],
            ),
          ),
          Divider(thickness: 1),
          Expanded(
            child: ListView(
              children: [


                ListTile(
                  leading: Icon(Icons.lock,color: Colors.black,),
                  title: Text("t_035".tr,style: TextStyle(color: Colors.black),),
                  onTap: () {
                    if( MediaQuery.of(context).size.width > 880 ){
                      popupAtualizarSenhaUsuarioAtual(context);
                    }else{
                      popupAtualizarSenhaUsuarioAtualVertical(context);
                    }
                  }, //
                ),

                ListTile(
                  leading: Icon(Icons.exit_to_app,color: Colors.black,),
                  title: Text("Logout",style: TextStyle(color: Colors.black),),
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
