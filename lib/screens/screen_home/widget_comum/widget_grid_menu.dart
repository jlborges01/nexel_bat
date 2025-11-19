//
//
//
//---------------------------------------
import 'package:flutter/material.dart';
import 'package:nexel/utils/variaveis_globais.dart';
import 'package:nexel/widget_comum/widget_comun.dart';
import 'package:responsive_grid_list/responsive_grid_list.dart';
import 'package:get/get.dart';

//
//
//------------------------------------------
double largura = 0.0;
double containerSizelargura = 200;
double containerSizeAltura = 120;
double containerSizeMinwidth = 120;
double gridMenuLeftPadding = 10;
double gridMenuRightPadding = 10;
bool deviceHorizontal = false;

//
//
//
//---------------------------------------
Widget gridMenu(BuildContext context) {
  //
  largura = MediaQuery.of(context).size.width;

  bool deviceHorizontal = false;

  if (largura > 750) {
    containerSizelargura = 320;
    containerSizeAltura = 120;
    containerSizeMinwidth = 220;
    gridMenuLeftPadding = 40;
    gridMenuRightPadding = 40;
    deviceHorizontal = true;
  } else {
    containerSizelargura = 200;
    containerSizeAltura = 120;
    containerSizeMinwidth = 120;
    gridMenuLeftPadding = 10;
    gridMenuRightPadding = 10;
    deviceHorizontal = false;
  }

  deviceHorizontal =
      MediaQuery.of(context).size.width > 880 && MediaQuery.of(context).size.height > 500;

  return Expanded(
    child: Padding(
      padding: EdgeInsets.only(
        left: deviceHorizontal ? 60.0 : 10.0,
        right: deviceHorizontal ? 60.0 : 10.0,
      ),
      child: ResponsiveGridList(
        minItemWidth: containerSizeMinwidth,
        children: List.generate(Globais.menuOptions.length, (index) => index + 1).map((i) {
          return InkWell(
            onTap: () {
              Get.toNamed(Globais.menuOptions[i - 1]['screen']);
            },
            child: Container(
              margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5),
                color: Globais.menuOptions[i - 1]['color'],
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black26,
                    spreadRadius: 1,
                    blurRadius: 5,
                    offset: Offset(5, 5),
                  ),
                ],
              ),
              width: containerSizelargura,
              height: containerSizeAltura,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Globais.menuOptions[i - 1]['icon'],
                    color: Globais.corAppBar,
                    size: 40, //
                  ),
                  SizedBox(height: 10),
                  TextoSimples(
                    texto: '${Globais.menuOptions[i - 1]['title']}'.tr,
                    tamanho: 16,
                    cor: Globais.corAppBar,
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    ),
  );
}
