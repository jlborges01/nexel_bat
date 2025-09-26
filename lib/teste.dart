import 'package:flutter/material.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';

class ColorPickerPage extends StatefulWidget {
  const ColorPickerPage({super.key});

  @override
  State<ColorPickerPage> createState() => _ColorPickerPageState();
}

class _ColorPickerPageState extends State<ColorPickerPage> {
  Color selectedColor = Color(int.parse('FF000000'.replaceFirst('#', ''), radix: 16));
  Color selectedColorBackground = Color(int.parse('FFffff00'.replaceFirst('#', ''), radix: 16));
  double tamanhoFonte = 15;

  void _openColorPicker() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Escolha uma cor"),
          content: SingleChildScrollView(
            child: ColorPicker(
              pickerColor: selectedColor,
              onColorChanged: (color) {
                setState(() {
                  selectedColor = color;
                });
              },
              // ignore: deprecated_member_use
              showLabel: true,
              pickerAreaHeightPercent: 0.8,
            ),
          ),
          actions: [
            TextButton(
              child: const Text("Fechar"),
              onPressed: () {
                print('cor selecionada ${selectedColor.toARGB32().toRadixString(16).padLeft(8, '0').toUpperCase()}');

                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  void _openColorCaixinha() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Escolha uma cor"),
          content: SingleChildScrollView(
            child: ColorPicker(
              pickerColor: selectedColorBackground,
              onColorChanged: (color) {
                setState(() {
                  selectedColorBackground = color;
                });
              },
              // ignore: deprecated_member_use
              showLabel: true,
              pickerAreaHeightPercent: 0.8,
            ),
          ),
          actions: [
            TextButton(
              child: const Text("Fechar"),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Color Picker Example")),
      body: Padding(
        padding: EdgeInsets.only(left: 15.0, right: 15.0, top: 20.0),
        child: ListView(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Container(
                  width: 250,
                  height: 80,
                  decoration: BoxDecoration(
                    color: selectedColorBackground,
                    borderRadius: BorderRadius.circular(20), // bordas arredondadas
                    border: Border.all(
                      color: Colors.blueGrey,
                      width: 1, // espessura
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      "mensagem recebida:",
                      style: TextStyle(color: selectedColor, fontSize: tamanhoFonte),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                ElevatedButton(onPressed: _openColorPicker, child: const Text("Cor do texto")),
                ElevatedButton(onPressed: _openColorCaixinha, child: const Text("Cor da caixinha")),
                Text("Valor: ${tamanhoFonte.toStringAsFixed(0)}"),
                Slider(
                  value: tamanhoFonte,
                  min: 15.0,
                  max: 25.0,
                  label: tamanhoFonte.toStringAsFixed(0),
                  onChanged: (novoValor) {
                    setState(() {
                      tamanhoFonte = novoValor;
                    });
                  },
                ),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 250,
                  height: 80,
                  decoration: BoxDecoration(
                    color: selectedColorBackground,
                    borderRadius: BorderRadius.circular(20), // bordas arredondadas
                    border: Border.all(
                      color: Colors.blueGrey,
                      width: 1, // espessura
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      "mensagem enviada:",
                      style: TextStyle(color: selectedColor, fontSize: tamanhoFonte),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                ElevatedButton(onPressed: _openColorPicker, child: const Text("Cor do texto")),
                ElevatedButton(onPressed: _openColorCaixinha, child: const Text("Cor da caixinha")),
                Text("Valor: ${tamanhoFonte.toStringAsFixed(0)}"),
                Slider(
                  value: tamanhoFonte,
                  min: 15.0,
                  max: 25.0,
                  label: tamanhoFonte.toStringAsFixed(0),
                  onChanged: (novoValor) {
                    setState(() {
                      tamanhoFonte = novoValor;
                    });
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
