import 'package:core_ui/core_ui.dart';
import 'package:flutter/material.dart';
import 'package:ionicons/ionicons.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  String? _selectedObjective;
  bool _isLoading = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _register() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);
      await Future.delayed(const Duration(seconds: 2));
      if (!mounted) return;
      setState(() => _isLoading = false);
      Navigator.pushNamed(context, '/home');
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        forceMaterialTransparency: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          'Crie sua conta',
          style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Form(
              key: _formKey,
              child: Column(
                children: [
                  //!Campo nome
                  CoreInput(
                    label: 'Nome completo',
                    hint: 'Digite seu nome completo',
                    prefixIcon: Ionicons.person_outline,
                    controller: _nameController,
                    size: CoreInputSize.lg,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Por favor, insira seu nome completo';
                      }
                      return null;
                    },
                    fillColor: color.surface,
                    variant: CoreInputVariant.filled,
                  ),
                  SizedBox(height: 20),

                  //!Campo email
                  CoreInput(
                    label: 'Email',
                    hint: 'Digite seu email',
                    prefixIcon: Ionicons.mail_outline,
                    controller: _emailController,
                    size: CoreInputSize.lg,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Por favor, insira seu email';
                      }
                      return null;
                    },
                    fillColor: color.surface,
                    variant: CoreInputVariant.filled,
                  ),
                  SizedBox(height: 20),

                  //!Campo senha
                  CoreInput(
                    label: 'Senha',
                    hint: 'Digite sua senha',
                    prefixIcon: Ionicons.lock_closed_outline,
                    suffixIcon: Ionicons.eye_outline,
                    passwordRules: [
                      PasswordRule(
                        label: 'Senha deve ter pelo menos 6 caracteres',
                        check: (value) => value.length >= 6,
                      ),
                      PasswordRule(
                        label: 'Senha deve conter pelo menos um número',
                        check: (value) => value.contains(RegExp(r'[0-9]')),
                      ),
                      PasswordRule(
                        label:
                            'Senha deve conter pelo menos uma letra maiúscula',
                        check: (value) => value.contains(RegExp(r'[A-Z]')),
                      ),
                      PasswordRule(
                        label:
                            'Senha deve conter pelo menos uma letra minúscula',
                        check: (value) => value.contains(RegExp(r'[a-z]')),
                      ),
                    ],
                    controller: _passwordController,
                    size: CoreInputSize.lg,
                    obscureText: true,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Por favor, insira sua senha';
                      }
                      return null;
                    },
                    fillColor: color.surface,
                    variant: CoreInputVariant.filled,
                  ),
                  SizedBox(height: 20),

                  //!Campo confirmar senha
                  CoreInput(
                    label: 'Confirmar senha',
                    hint: 'Digite sua senha',
                    controller: _confirmPasswordController,
                    obscureText: true,
                    prefixIcon: Ionicons.lock_closed_outline,
                    suffixIcon: Ionicons.eye_outline,
                    size: CoreInputSize.lg,
                    passwordRules: [
                      PasswordRule(
                        label: 'Senhas não coincidem',
                        check: (value) => value == _passwordController.text,
                      ),
                    ],
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Por favor, insira sua senha';
                      }
                      return null;
                    },
                    fillColor: color.surface,
                    variant: CoreInputVariant.filled,
                  ),
                  const SizedBox(height: 20),

                  //!Campo objetivo
                  CoreSelect<String>(
                    label: 'Qual seu objetivo?',
                    hint: 'Selecione seu objetivo',
                    value: _selectedObjective,
                    prefixIcon: Ionicons.layers_outline,
                    size: CoreInputSize.lg,
                    variant: CoreInputVariant.filled,
                    fillColor: color.surface,
                    items: const [
                      DropdownMenuItem(
                        value: '',
                        child: Text('Selecione seu objetivo'),
                      ),
                      DropdownMenuItem(
                        value: 'emagrecimento',
                        child: Text('Emagrecimento'),
                      ),
                      DropdownMenuItem(
                        value: 'hipertrofia',
                        child: Text('Hipertrofia (Ganho de massa)'),
                      ),
                      DropdownMenuItem(
                        value: 'performance',
                        child: Text('Performance'),
                      ),
                      DropdownMenuItem(
                        value: 'saude',
                        child: Text('Saúde e Bem-estar'),
                      ),
                    ],
                    onChanged: (value) {
                      setState(() {
                        _selectedObjective = value;
                      });
                    },
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Por favor, selecione seu objetivo';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 30),

                  //!Botão criar conta
                  CoreButton(
                    label: _isLoading ? '' : 'Criar conta',
                    isLoading: _isLoading,
                    size: CoreButtonSize.lg,
                    fullWidth: true,
                    onPressed: _register,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
