import 'package:flutter/material.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmController = TextEditingController();

  bool hidePassword = true;
  bool hideConfirm = true;

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmController.dispose();
    super.dispose();
  }

  String? validateName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Введите имя';
    }
    if (value.trim().length < 2) {
      return 'Имя слишком короткое';
    }
    return null;
  }

  String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Введите email';
    }
    final emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
    if (!emailRegex.hasMatch(value.trim())) {
      return 'Введите корректный email';
    }
    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Введите пароль';
    }
    if (value.length < 6) {
      return 'Пароль должен быть не короче 6 символов';
    }
    return null;
  }

  String? validateConfirm(String? value) {
    if (value == null || value.isEmpty) {
      return 'Повторите пароль';
    }
    if (value != passwordController.text) {
      return 'Пароли не совпадают';
    }
    return null;
  }

  void submitForm() {
    if (formKey.currentState!.validate()) {
      debugPrint('===== Регистрация =====');
      debugPrint('Имя: ${nameController.text.trim()}');
      debugPrint('Email: ${emailController.text.trim()}');
      debugPrint('Пароль: ${passwordController.text}');
      debugPrint('Повтор пароля: ${confirmController.text}');
      debugPrint('=======================');

      Navigator.pushReplacementNamed(context, '/home');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(24),
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 24),
                _buildHeader(),
                const SizedBox(height: 32),
                _buildNameField(),
                const SizedBox(height: 16),
                _buildEmailField(),
                const SizedBox(height: 16),
                _buildPasswordField(),
                const SizedBox(height: 16),
                _buildConfirmField(),
                const SizedBox(height: 32),
                FilledButton(
                  onPressed: submitForm,
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 4),
                    child: Text('Зарегистрироваться'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      children: [
        CircleAvatar(
          radius: 36,
          backgroundColor: colors.primaryContainer,
          child: Icon(
            Icons.family_restroom,
            size: 36,
            color: colors.onPrimaryContainer,
          ),
        ),
        SizedBox(height: 16),
        Text('Family Organizer', style: textTheme.headlineSmall),
        SizedBox(height: 4),
        Text('Создайте аккаунт', style: textTheme.bodyLarge),
      ],
    );
  }

  Widget _buildNameField() {
    return TextFormField(
      controller: nameController,
      validator: validateName,
      textInputAction: TextInputAction.next,
      decoration: InputDecoration(
        labelText: 'Имя',
        prefixIcon: Icon(Icons.person_outline),
        border: OutlineInputBorder(),
      ),
    );
  }

  Widget _buildEmailField() {
    return TextFormField(
      controller: emailController,
      validator: validateEmail,
      keyboardType: TextInputType.emailAddress,
      textInputAction: TextInputAction.next,
      decoration: InputDecoration(
        labelText: 'Email',
        prefixIcon: Icon(Icons.email_outlined),
        border: OutlineInputBorder(),
      ),
    );
  }

  Widget _buildPasswordField() {
    return TextFormField(
      controller: passwordController,
      validator: validatePassword,
      obscureText: hidePassword,
      textInputAction: TextInputAction.next,
      decoration: InputDecoration(
        labelText: 'Пароль',
        prefixIcon: Icon(Icons.lock_outline),
        border: OutlineInputBorder(),
        suffixIcon: IconButton(
          icon: Icon(hidePassword ? Icons.visibility_off : Icons.visibility),
          onPressed: () {
            setState(() {
              hidePassword = !hidePassword;
            });
          },
        ),
      ),
    );
  }

  Widget _buildConfirmField() {
    return TextFormField(
      controller: confirmController,
      validator: validateConfirm,
      obscureText: hideConfirm,
      textInputAction: TextInputAction.done,
      onFieldSubmitted: (_) => submitForm(),
      decoration: InputDecoration(
        labelText: 'Повторите пароль',
        prefixIcon: Icon(Icons.lock_outline),
        border: OutlineInputBorder(),
        suffixIcon: IconButton(
          icon: Icon(hideConfirm ? Icons.visibility_off : Icons.visibility),
          onPressed: () {
            setState(() {
              hideConfirm = !hideConfirm;
            });
          },
        ),
      ),
    );
  }
}
