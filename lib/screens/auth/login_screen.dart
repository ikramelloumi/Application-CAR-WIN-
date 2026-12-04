import 'package:flutter/material.dart';
import '../../routes/app_routes.dart';
import '../../services/auth_service.dart';
import '../../utils/date_utils.dart';
import '../../widgets/auth_header.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_textfield.dart';
import '../home_screen.dart';
import 'register_screen.dart';

/// Écran de connexion (StatefulWidget : l'état change avec la saisie).
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  final _auth = AuthService();

  bool _showPassword = false;
  bool _loading = false;
  String? _error;

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _loading = true;
      _error = null;
    });
    final user = await _auth.login(_emailCtrl.text, _passCtrl.text);
    if (!mounted) return;
    if (user == null) {
      setState(() {
        _loading = false;
        _error = 'Adresse e-mail ou mot de passe incorrect.';
      });
    } else {
      AppRoutes.replaceAll(context, HomeScreen(user: user));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            const AuthHeader(title: 'Connexion', subtitle: 'Bon retour !'),
            Padding(
              padding: const EdgeInsets.all(24),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    CustomTextField(
                      controller: _emailCtrl,
                      label: 'Adresse e-mail',
                      icon: Icons.email_outlined,
                      keyboardType: TextInputType.emailAddress,
                      validator: (v) {
                        if (v == null || v.trim().isEmpty) {
                          return 'Champ obligatoire';
                        }
                        if (!AppDateUtils.isValidEmail(v)) {
                          return 'Format d\'e-mail invalide';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 14),
                    CustomTextField(
                      controller: _passCtrl,
                      label: 'Mot de passe',
                      icon: Icons.lock_outline,
                      obscureText: !_showPassword,
                      validator: (v) => (v == null || v.isEmpty)
                          ? 'Champ obligatoire'
                          : null,
                    ),
                    CheckboxListTile(
                      value: _showPassword,
                      onChanged: (v) =>
                          setState(() => _showPassword = v ?? false),
                      title: const Text('Afficher le mot de passe'),
                      controlAffinity: ListTileControlAffinity.leading,
                      contentPadding: EdgeInsets.zero,
                    ),
                    if (_error != null)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Text(_error!,
                            style: const TextStyle(color: Colors.red)),
                      ),
                    CustomButton(
                      label: 'Se connecter',
                      icon: Icons.login,
                      isLoading: _loading,
                      onPressed: _submit,
                    ),
                    const SizedBox(height: 8),
                    TextButton(
                      onPressed: () =>
                          AppRoutes.push(context, const RegisterScreen()),
                      child: const Text('Pas de profil ? Créer un compte'),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
