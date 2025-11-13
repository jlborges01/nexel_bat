//
//
//----------------------------------------------------------
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexel/utils/variaveis_globais.dart';
import 'package:nexel/widget_comum/widget_comun.dart';

//
//
//----------------------------------------------------------
void popupConfigurarFabrica(BuildContext context) {
  //
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (_) => Dialog(
      backgroundColor: Colors.white,
      insetPadding: EdgeInsets.all(5),
      child: Container(
        width:
            MediaQuery.of(context).size.width *
            (MediaQuery.of(context).size.width < 400 ? 0.9 : 0.6),
        height: 400,
        margin: EdgeInsets.all(20),
        child: StatefulBuilder(
          builder: (context, setState) {
            return Column(
              children: [
                TextoSimples(texto: 'configurar fábrica', tamanho: 14, bold: true),
                Divider(height: 1),
                SizedBox(height: 20),
                Expanded(
                  child: ListView.builder(
                    itemCount: 3,
                    shrinkWrap: true,
                    itemBuilder: (context, index) {
                      return Row(
                        children: [
                          SizedBox(width: 80, child: TextoSimples(texto: 'check', tamanho: 10)),
                          Expanded(
                            child: TextoSimples(texto: 'nome fabrica', tamanho: 16), //
                          ),
                        ],
                      );
                    },
                  ),
                ),
                Divider(height: 1),
                SizedBox(height: 10),
                Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        Get.back();
                      },
                      style: ButtonStyle(
                        shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                          RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0)),
                        ),
                        backgroundColor: MaterialStateProperty.all(Globais.corAppBar),
                        foregroundColor: MaterialStateProperty.all(Colors.white),
                      ),
                      child: Text('t_009'.tr, style: TextStyle(fontSize: 16)),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        Get.back();
                      },
                      style: ButtonStyle(
                        shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                          RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0)),
                        ),
                        backgroundColor: MaterialStateProperty.all(Globais.corAppBar),
                        foregroundColor: MaterialStateProperty.all(Colors.white),
                      ),
                      child: Text('t_008'.tr, style: TextStyle(fontSize: 16)),
                    ),
                  ],
                ),
              ],
            );
          },
        ),
      ),
    ),
  );
}
