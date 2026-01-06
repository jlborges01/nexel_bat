//
//
//
class Usuario {
  String? codRecord = '';
  String? userLogin = '';
  String? nomeUsuario = '';
  String? email = '';
  String? profile = '';
  String? codRecordFabrica = '';
  String? codFabrica = '';
  String? desFabrica = '';
  String? token = '';
  String? ipServidor = '';
  String? nomeDevice = '';
  String? ipDevice = '';
  String? indActive = '';
  String? codRecordDepartamento = '';
  String? codRecordWorkcenter = '';

  Usuario({
    this.codRecord,
    this.userLogin = '',
    this.nomeUsuario,
    this.email,
    this.profile,
    this.codRecordFabrica,
    this.codFabrica,
    this.desFabrica,
    this.token,
    this.ipServidor,
    this.nomeDevice,
    this.ipDevice,
    this.indActive,
    this.codRecordDepartamento,
    this.codRecordWorkcenter
  });

  void limpar() {
    // agora limpar manualmente a instância ou criar uma nova
  }

  Map<String, dynamic> toJson() => {
    'cod_record': codRecord,
    'user_login': userLogin,
    'nome_usuario': nomeUsuario,
    'email': email,
    'profile': profile,
    'cod_record_fabrica': codRecordFabrica,
    'cod_fabrica': codFabrica,
    'des_fabrica': desFabrica,
    'token': token,
    'ip_servidor': ipServidor,
    'nome_device': nomeDevice,
    'ip_device': ipDevice,
    'ind_active': indActive,
    'cod_record_departamento': codRecordDepartamento,
    'cod_record_workcenter': codRecordWorkcenter,
  };

  factory Usuario.fromJson(Map<String, dynamic> json) => Usuario(
    codRecord: json['cod_record'] ?? '',
    userLogin: json['user_login'] ?? '',
    nomeUsuario: json['nome_usuario'] ?? '',
    email: json['email'] ?? '',
    profile: json['profile'] ?? '',
    codRecordFabrica: json['cod_record_fabrica'] ?? '',
    codFabrica: json['cod_fabrica'] ?? '',
    desFabrica: json['des_fabrica'] ?? '',
    token: json['token'] ?? '',
    ipServidor: json['ip_servidor'] ?? '',
    nomeDevice: json['nome_device'] ?? '',
    ipDevice: json['ip_device'] ?? '',
    indActive: json['ind_active'] ?? '',
    codRecordDepartamento: json['cod_record_departamento'] ?? '',
    codRecordWorkcenter: json['cod_record_workcenter'] ?? '',
  );
}
