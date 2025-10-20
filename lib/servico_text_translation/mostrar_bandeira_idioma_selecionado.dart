//
//
//
import 'package:flutter/material.dart';
import 'package:nexel/utils/variaveis_globais.dart';
import 'dialog_selecao_language.dart';

//
//
//
class BandeiraIdiomas extends StatelessWidget {
  const BandeiraIdiomas({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        GestureDetector(
          onTap: () {
            dialogSelecionarIdioma(context);
          },
          child: SizedBox(
            width: 30, //
            height: 30,
            child: Image.memory(Globais.idiomaPicture),
          ),
        ),
        SizedBox(width: 10),
      ],
    );
  }
}
