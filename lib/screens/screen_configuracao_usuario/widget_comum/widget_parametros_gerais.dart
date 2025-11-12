



//
//
//
import 'package:flutter/material.dart';
import 'package:get/get.dart';




ExpansionTile parametrosGerais() {
  return ExpansionTile(
    title: Text('t_049'.tr),
    leading: Icon(Icons.build),
    children: <Widget>[
      ListTile(title: Text('Item 1')),
      ListTile(title: Text('Item 2')),
    ],
  );
}
