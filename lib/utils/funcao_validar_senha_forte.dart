


/*

  Mínimo de 8 caracteres
  Pelo menos 1 letra maiúscula (A-Z)
  Pelo menos 1 letra minúscula (a-z)
  Pelo menos 1 número (0-9)
  Pelo menos 1 caractere especial (!@#$%^& etc.)*
  Sem espaços

*/

bool isStrongPassword({ required String password }) {
  final strongRegex = RegExp(
      r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{12,}$'
  );
  return strongRegex.hasMatch(password);
}