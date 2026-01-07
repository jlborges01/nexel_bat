//
//
//
import 'package:flutter/material.dart';
import 'dialog_selecao_language.dart';

//
//
//
class BandeiraIdiomas extends StatelessWidget {
  const BandeiraIdiomas({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        dialogSelecionarIdioma(context);
      },
      child: SizedBox(
        width: 30, //
        height: 30,
        child: Image.asset('lib/assets/icone-idiomas.png', height: 30),
      ),
    );
  }
}

