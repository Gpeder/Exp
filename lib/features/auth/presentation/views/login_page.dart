import 'package:core_ui/core_ui.dart';
import 'package:flutter/material.dart';
import 'package:gym_quest_app/core/constants/images.dart';
import 'package:gym_quest_app/features/auth/presentation/widgets/socialbutton.dart';
import 'package:ionicons/ionicons.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool _isObscure = true;
  bool _isLoading = false;
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  void _toggleObscure() {
    setState(() {
      _isObscure = !_isObscure;
    });
  }

  void _login() async {
    setState(() {
      _isLoading = true;
    });
    await Future.delayed(const Duration(seconds: 2));
    if (!mounted) return;

    if (_formKey.currentState!.validate()) {
      Navigator.pushNamed(context, '/home');
      setState(() {
        _isLoading = false;
      });
    } else {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final color = Theme.of(context).colorScheme;
    final height = MediaQuery.of(context).size.height;
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _headerLogin(height, color, textTheme),
              _formLogin(color, textTheme),
              _footerLogin(color, textTheme),
            ],
          ),
        ),
      ),
    );
  }

  Column _headerLogin(double height, ColorScheme color, TextTheme textTheme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: height * 0.05),
        Container(
          height: 80,
          width: 80,
          decoration: BoxDecoration(
            color: color.primary,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Center(
            child: Icon(Icons.fitness_center, size: 40, color: color.onPrimary),
          ),
        ),
        const SizedBox(height: 20),
        Text('Acesse sua conta', style: textTheme.titleMedium),
        const SizedBox(height: 50),
      ],
    );
  }

  Form _formLogin(ColorScheme color, TextTheme textTheme) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          //! input de email
          CoreInput(
            label: 'Email',
            hint: 'Digite seu email',
            prefixIcon: Ionicons.mail_outline,
            controller: _emailController,
            keyboardType: TextInputType.emailAddress,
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

          const SizedBox(height: 20),

          //! input de senha
          CoreInput(
            label: 'Senha',
            hint: 'Digite sua senha',
            prefixIcon: Ionicons.lock_closed_outline,
            suffixIcon: _isObscure ? Ionicons.eye_off_outline : Ionicons.eye_outline,
            size: CoreInputSize.lg,
            keyboardType: TextInputType.visiblePassword,
            obscureText: _isObscure,
            onSuffixTap: _toggleObscure,
            controller: _passwordController,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Por favor, insira sua senha';
              }
              return null;
            },
            fillColor: color.surface,
            variant: CoreInputVariant.filled,
          ),
          const SizedBox(height: 10),
          GestureDetector(
            onTap: () {},
            child: Text('Esqueceu sua senha?', style: textTheme.bodyMedium),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Column _footerLogin(ColorScheme color, TextTheme textTheme) {
    return Column(
      children: [
        CoreButton(
          label: _isLoading ? '' : 'Entrar',
          isLoading: _isLoading,
          size: CoreButtonSize.lg,
          fullWidth: true,
          onPressed: _login,
        ),
        const SizedBox(height: 20),

        //! divider de separação
        Row(
          children: [
            Expanded(
              child: Container(
                height: 1,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      color.outline.withValues(alpha: 0),
                      color.outline.withValues(alpha: 0.5),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                'ou continue com',
                style: textTheme.bodySmall?.copyWith(
                  color: color.outline,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.2,
                ),
              ),
            ),
            Expanded(
              child: Container(
                height: 1,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      color.outline.withValues(alpha: 0.5),
                      color.outline.withValues(alpha: 0),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 30),

        //! botões de login secundarios
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            SocialButton(icon: AppImages.google, label: 'Google', onTap: () {}),
            SocialButton(icon: AppImages.apple, label: 'Apple', onTap: () {}),
            SocialButton(
              icon: AppImages.facebook,
              label: 'Facebook',
              onTap: () {},
            ),
          ],
        ),
        const SizedBox(height: 40),

        //! botao de cadastro
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Ainda não tem uma conta? ', style: textTheme.bodyMedium),
            GestureDetector(
              onTap: () {
                Navigator.pushNamed(context, '/register');
              },
              child: Text(
                'Cadastre-se',
                style: textTheme.bodyMedium!.copyWith(color: color.primary),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
