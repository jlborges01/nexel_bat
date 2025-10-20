//
//
//
//
import 'package:get/get.dart';

//
//
//
class MyTranslations extends Translations {
  final Map<String, Map<String, String>> _keys;
  MyTranslations(this._keys);

  @override
  Map<String, Map<String, String>> get keys => _keys;
}
