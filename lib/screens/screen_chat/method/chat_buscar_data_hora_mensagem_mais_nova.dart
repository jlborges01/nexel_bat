//
//
//
//------------------------------------------
import 'package:intl/intl.dart';

//
//
//
//------------------------------------------
String buscarDataHoraMensagemMaisNova({required String dataHoraRegistro}) {
  DateTime dttRecord = DateTime.parse(dataHoraRegistro);

  String dataAtual = DateFormat('yyyy-MM-dd').format(DateTime.now());
  String dataRecord = DateFormat('yyyy-MM-dd').format(dttRecord);
  String dataMensagemMaisRecente = DateFormat('HH:mm').format(dttRecord);

  if (dataAtual != dataRecord) {
    dataMensagemMaisRecente = DateFormat('dd/MM').format(dttRecord);
  }
  return dataMensagemMaisRecente;
}
