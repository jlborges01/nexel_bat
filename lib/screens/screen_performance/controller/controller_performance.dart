//
//
//------------------------------------------
import 'dart:convert';

import 'package:get/get.dart';
import 'package:nexel/comunicacao_api/get/get_busca_valores_performance.dart';
import 'package:nexel/comunicacao_api/post/post_adicionar_user_screen.dart';
import 'package:nexel/models/model_performance.dart';

//
//
//------------------------------------------
class ControllerPerformance extends GetxController {
  //
  static ControllerPerformance get to => Get.find();

  List<ModelPerformance> listaDadosPerformance = [];
  List<ModelPerformance> listaDadosCelula = [];
  List<ModelPerformance> listaDadosLinha = [];

  bool carregandoValores = true;
  bool carregandoValoresCelula = true;

  double smdValorOee = 0.0;
  double smdVolumeTotal = 0;

  double smdValorMtbf = 0.0;
  int smdValorUptime = 0;
  int smdValorQtdParadas = 0;

  //
  //
  //------------------------------------------
  @override
  void onInit() {
    super.onInit();
    print('iniciou o controller estrutura [$hashCode]');
    buscarValoresPerformance();
    enviarAtualizacaoScreen(descricaoScreen: 'ScreenPerformance');

  }

  //
  //
  //------------------------------------------
  @override
  void onClose() {
    print('fechou o controller estrutura [$hashCode]');
    super.onClose();
  }

  //
  //
  //------------------------------------------
  Future<void> buscarValoresPerformance() async {
    try {
      carregandoValores = true;
      smdValorQtdParadas = 0;

      update(['graficoPrincipal']);

      String respostaServidor = await getBuscaValoresPerformance();

      print('resposta $respostaServidor');

      if (respostaServidor == 'erro' || respostaServidor == '') {
        carregandoValores = false;
        update(['graficoPrincipal']);
        return;
      }

      List<dynamic> jsonChamados = json.decode(respostaServidor);

      double tempProducaoTotal = 0.0;
      double tempProducaoTeorica = 0.0;

      for (int x = 0; x < jsonChamados.length; x++) {
        ModelPerformance perf = ModelPerformance();
        perf.valDepartamento = jsonChamados[x]['val_departamento'];
        perf.valCelula = jsonChamados[x]['val_celula'];
        perf.valLinha = jsonChamados[x]['val_linha'];
        perf.valWorkcenter = jsonChamados[x]['val_workcenter'];
        perf.valEquipmentType = jsonChamados[x]['val_equipmentType'];
        perf.codShift = jsonChamados[x]['cod_shift'];
        perf.valScheduleTime = jsonChamados[x]['val_scheduleTime'];
        perf.valProducaoTeorica = jsonChamados[x]['val_producaoTeorica'];
        perf.valProducaoTotal = jsonChamados[x]['val_producaoTotal'];
        perf.valUptime = jsonChamados[x]['val_uptime'];
        perf.valQtdParadas = jsonChamados[x]['val_qtd_paradas'];
        perf.dttAtualizacao = jsonChamados[x]['dtt_atualizacao'];
        listaDadosPerformance.add(perf);

        tempProducaoTeorica += double.parse(
          jsonChamados[x]['val_producaoTeorica'] == ''
              ? '0.0'
              : jsonChamados[x]['val_producaoTeorica'],
        );

        tempProducaoTotal += double.parse(
          jsonChamados[x]['val_producaoTotal'] == '' ? '0.0' : jsonChamados[x]['val_producaoTotal'],
        );

        smdValorUptime += int.parse(jsonChamados[x]['val_uptime']);
        smdValorQtdParadas += int.parse(jsonChamados[x]['val_qtd_paradas']);
      }

      smdValorOee = double.parse(
        (tempProducaoTotal / tempProducaoTeorica * 100).toStringAsFixed(1),
      );

      smdVolumeTotal = tempProducaoTotal / 1000;

      smdValorMtbf = double.parse(((smdValorUptime / smdValorQtdParadas) / 60).toStringAsFixed(1));

      carregandoValores = false;

      update(['graficoPrincipal']);

      buscarValoresCelula();
      //
    } catch (e) {
      print('erro buscarValoresPerformance: $e');
    }
  }

  //
  //
  //------------------------------------------
  Future<void> buscarValoresCelula() async {
    try {
      carregandoValoresCelula = true;

      listaDadosCelula.clear();

      update(['graficoCelula']);

      final Map<String, ModelPerformance> resultado = {};

      for (var item in listaDadosPerformance) {
        final chave = item.valCelula ?? '';

        if (!resultado.containsKey(chave)) {
          resultado[chave] = ModelPerformance()
            ..valCelula = chave
            ..valScheduleTime = '0'
            ..valProducaoTeorica = '0'
            ..valProducaoTotal = '0'
            ..valUptime = '0'
            ..valQtdParadas = '0';
        }

        final atual = resultado[chave]!;

        // Conversões
        double schedule = double.tryParse(item.valScheduleTime ?? '0') ?? 0;
        double teorica = double.tryParse(item.valProducaoTeorica ?? '0') ?? 0;
        double total = double.tryParse(item.valProducaoTotal ?? '0') ?? 0;
        double uptime = double.tryParse(item.valUptime ?? '0') ?? 0;
        double paradas = double.tryParse(item.valQtdParadas ?? '0') ?? 0;

        // Soma (convertendo o acumulado atual)
        double somaSchedule = double.tryParse(atual.valScheduleTime ?? '0')! + schedule;
        double somaTeorica = double.tryParse(atual.valProducaoTeorica ?? '0')! + teorica;
        double somaTotal = double.tryParse(atual.valProducaoTotal ?? '0')! + total;
        double somaUptime = double.tryParse(atual.valUptime ?? '0')! + uptime;
        double somaParadas = double.tryParse(atual.valQtdParadas ?? '0')! + paradas;

        // Armazena novamente como String
        atual.valScheduleTime = somaSchedule.toString();
        atual.valProducaoTeorica = somaTeorica.toString();
        atual.valProducaoTotal = somaTotal.toString();
        atual.valUptime = somaUptime.toString();
        atual.valQtdParadas = somaParadas.toString();
      }

      resultado.forEach((celula, item) {
        //
        item.valResultadoOEE =
            (double.parse(item.valProducaoTotal!) / double.parse(item.valProducaoTeorica!) * 100)
                .toStringAsFixed(1);
        //
        item.valResultadoMTBF =
            ((double.parse(item.valUptime!) / double.parse(item.valQtdParadas!)) / 60)
                .toStringAsFixed(1);
        //
        ModelPerformance novo = ModelPerformance();
        novo.valCelula = celula;
        novo.valProducaoTotal = (double.parse(item.valProducaoTotal!) / 1000).toStringAsFixed(0);
        novo.valQtdParadas = double.parse(item.valQtdParadas!).toStringAsFixed(0);
        novo.valResultadoOEE = item.valResultadoOEE;
        novo.valResultadoMTBF = item.valResultadoMTBF;
        listaDadosCelula.add(novo);
      });

      carregandoValoresCelula = false;

      update(['graficoCelula']);
      //
    } catch (e) {
      print('erro buscarValoresPerformance: $e');
    }
  }

  //
  //
  //------------------------------------------
}
