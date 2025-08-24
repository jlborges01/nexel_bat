//
//
//
import 'package:flutter/material.dart';
import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:nexel/main.dart';

//
//
//
class ScreenHome extends StatefulWidget {
  const ScreenHome({super.key});

  @override
  State<ScreenHome> createState() => _ScreenHomeState();
}

//
//
//
class _ScreenHomeState extends State<ScreenHome> {
  //
  //
  //

  @override
  void initState() {
    super.initState();

    final service = FlutterBackgroundService();

    service.invoke('usuario', usuario.toJson());
  }

  //
  //
  //
  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Container(color: Colors.brown, child: Text('tela home')),
      ),
    );
  }
}
