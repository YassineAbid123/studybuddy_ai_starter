class AuthValidators {
  static final _email = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

  static String? fullName(String? value) {
    final name = value?.trim() ?? '';
    if (name.isEmpty) return 'Le nom complet est obligatoire.';
    if (name.length < 2) return 'Le nom doit contenir au moins 2 caractères.';
    if (name.length > 40) return 'Le nom ne doit pas dépasser 40 caractères.';
    return null;
  }

  static String? email(String? value) {
    final email = value?.trim() ?? '';
    if (email.isEmpty) return 'L\'e-mail est obligatoire.';
    if (!_email.hasMatch(email)) return 'Le format de l\'e-mail n\'est pas valide.';
    return null;
  }

  static String? password(String? value) {
    final password = value ?? '';
    if (password.isEmpty) return 'Le mot de passe est obligatoire.';
    if (password.length < 6) {
      return 'Le mot de passe doit contenir au moins 6 caractères.';
    }
    return null;
  }
}
