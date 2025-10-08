import 'package:flutter/material.dart';
import 'package:nexel/widget_comum/widget_comun.dart';

class Teste extends StatefulWidget {
  const Teste({super.key});

  @override
  State<Teste> createState() => _TesteState();
}

class _TesteState extends State<Teste> {
  String? _selectedValue;

  final List<DropdownMenuItem<String>> _dropdownItems = [
    DropdownMenuItem(value: 'apple', child: Text('Texto Apple')),
    DropdownMenuItem(value: 'banana', child: Text('Texto Banana')),
    DropdownMenuItem(value: 'orange', child: Text('Texto Orange')),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Flutter Dropdown')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Selected Fruit: ${_selectedValue ?? "None"}'),
            SizedBox(height: 20),
            Container(
              width: 300,
              height: 30,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey, width: 1),
                borderRadius: BorderRadius.circular(5),
              ),
              padding: EdgeInsets.symmetric(horizontal: 5, vertical: 2),
              child: DropdownButton<String>(
                isExpanded: true,
                value: _selectedValue,
                items: _dropdownItems,

                onChanged: (String? newValue) {
                  setState(() {
                    _selectedValue = newValue;
                  });
                },
                style: TextStyle(color: Colors.black, fontSize: 12, fontFamily: 'Roboto-Light'),
                hint: TextoSimples(texto: 'selecione a fruta', tamanho: 12), // Optional hint text
                underline: SizedBox(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
