import 'package:flutter/material.dart';

class AuthPage extends StatefulWidget {
  // Вызывается, когда вход или регистрация прошли успешно
  final VoidCallback onSuccess;

  const AuthPage({super.key, required this.onSuccess});

  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> {
  static const Color _blue = Color(0xFF2563FF);
  static const Color _dark = Color(0xFF0F172A);
  static const Color _grey = Color(0xFF64748B);
  static const Color _fieldBg = Color(0xFFF8FAFC);
  static const Color _border = Color(0xFFE2E8F0);
  static const Color _green = Color(0xFF10B981);

  bool _isLogin = true;
  bool _hidePassword = true;
  bool _agree = true;

  final _loginController = TextEditingController();
  final _loginPasswordController = TextEditingController();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _regPasswordController = TextEditingController();

  @override
  void dispose() {
    _loginController.dispose();
    _loginPasswordController.dispose();
    _nameController.dispose();
    _phoneController.dispose();
    _regPasswordController.dispose();
    super.dispose();
  }

  // ---------- логика ----------

  // 0 - пусто, 1 - слабый, 2 - средний, 3 - надёжный
  int _passwordStrength() {
    final p = _regPasswordController.text;
    if (p.isEmpty) return 0;
    int score = 0;
    if (p.length >= 8) score++;
    if (RegExp(r'[0-9]').hasMatch(p)) score++;
    if (RegExp(r'[A-Za-zА-Яа-я]').hasMatch(p) &&
        RegExp(r'[^A-Za-zА-Яа-я0-9]|[A-ZА-Я]').hasMatch(p)) {
      score++;
    }
    return score == 0 ? 1 : score;
  }

  void _showMessage(String text) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  void _onLoginPressed() {
    if (_loginController.text.trim().isEmpty ||
        _loginPasswordController.text.isEmpty) {
      _showMessage('Введите телефон или email и пароль');
      return;
    }
    widget.onSuccess();
  }

  void _onContinuePressed() {
    if (_nameController.text.trim().isEmpty) {
      _showMessage('Введите имя и фамилию');
      return;
    }
    if (_phoneController.text.trim().length < 10) {
      _showMessage('Введите номер телефона');
      return;
    }
    if (_regPasswordController.text.length < 6) {
      _showMessage('Пароль должен быть не короче 6 символов');
      return;
    }
    if (!_agree) {
      _showMessage('Нужно согласиться с правилами сервиса');
      return;
    }
    // Шаги 2 и 3 пока не сделаны, поэтому сразу заходим в приложение
    widget.onSuccess();
  }

  // ---------- build ----------

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildTabs(),
              const SizedBox(height: 28),
              if (_isLogin) _buildLoginForm() else _buildRegisterForm(),
            ],
          ),
        ),
      ),
    );
  }

  // ---------- переключатель Вход / Регистрация ----------

  Widget _buildTabs() {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F5F9),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          _buildTabButton('Вход', _isLogin, () {
            setState(() => _isLogin = true);
          }),
          _buildTabButton('Регистрация', !_isLogin, () {
            setState(() => _isLogin = false);
          }),
        ],
      ),
    );
  }

  Widget _buildTabButton(String title, bool active, VoidCallback onTap) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            color: active ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(16),
            boxShadow: active
                ? [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.06),
                      blurRadius: 6,
                      offset: const Offset(0, 2),
                    ),
                  ]
                : [],
          ),
          alignment: Alignment.center,
          child: Text(
            title,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: active ? _dark : _grey,
            ),
          ),
        ),
      ),
    );
  }

  // ---------- вход ----------

  Widget _buildLoginForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Text(
          'С возвращением! 👋',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w800,
            color: _dark,
          ),
        ),
        const SizedBox(height: 6),
        const Text(
          'Войдите в свой семейный аккаунт',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 14, color: _grey),
        ),
        const SizedBox(height: 28),
        _buildLabel('Телефон или Email'),
        const SizedBox(height: 8),
        _buildTextField(
          controller: _loginController,
          hint: '+7 (701) 123-45-67',
          keyboardType: TextInputType.emailAddress,
        ),
        const SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildLabel('Пароль'),
            GestureDetector(
              onTap: () => _showMessage('Восстановление пароля пока не готово'),
              child: const Text(
                'Забыли?',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: _blue,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        _buildTextField(
          controller: _loginPasswordController,
          hint: 'Пароль',
          obscure: _hidePassword,
          suffix: IconButton(
            icon: Icon(
              _hidePassword ? Icons.visibility_off : Icons.visibility,
              color: Colors.grey,
              size: 20,
            ),
            onPressed: () => setState(() => _hidePassword = !_hidePassword),
          ),
        ),
        const SizedBox(height: 20),
        _buildMainButton('Войти в систему', _onLoginPressed),
        const SizedBox(height: 28),
        const Text(
          'Или войдите через',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 12, color: Color(0xFF94A3B8)),
        ),
        const SizedBox(height: 14),
        _buildSocialButtons(),
      ],
    );
  }

  Widget _buildSocialButtons() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _buildSocialButton(
          const Icon(Icons.g_mobiledata, size: 32, color: Color(0xFFEA4335)),
          () => _showMessage('Вход через Google пока не готов'),
        ),
        const SizedBox(width: 14),
        _buildSocialButton(
          const Icon(Icons.send, size: 20, color: Color(0xFF229ED9)),
          () => _showMessage('Вход через Telegram пока не готов'),
        ),
      ],
    );
  }

  Widget _buildSocialButton(Widget icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: _border),
        ),
        child: Center(child: icon),
      ),
    );
  }

  // ---------- регистрация ----------

  Widget _buildRegisterForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _buildStepHeader(),
        const SizedBox(height: 20),
        _buildLabel('Ваше имя и фамилия'),
        const SizedBox(height: 8),
        _buildTextField(
          controller: _nameController,
          hint: 'Тамир Омаров',
          suffix: const Icon(Icons.person_outline, color: Colors.grey),
        ),
        const SizedBox(height: 18),
        _buildLabel('Номер телефона (Казахстан)'),
        const SizedBox(height: 8),
        _buildTextField(
          controller: _phoneController,
          hint: '+7 (777) 701-12-34',
          keyboardType: TextInputType.phone,
          suffix: _buildSmsBadge(),
        ),
        const SizedBox(height: 18),
        _buildLabel('Придумайте пароль'),
        const SizedBox(height: 8),
        _buildTextField(
          controller: _regPasswordController,
          hint: 'Пароль',
          obscure: _hidePassword,
          onChanged: (_) => setState(() {}),
          suffix: IconButton(
            icon: Icon(
              _hidePassword ? Icons.visibility_off : Icons.visibility,
              color: Colors.grey,
              size: 20,
            ),
            onPressed: () => setState(() => _hidePassword = !_hidePassword),
          ),
        ),
        const SizedBox(height: 10),
        _buildStrengthBar(),
        const SizedBox(height: 18),
        _buildAgreement(),
        const SizedBox(height: 16),
        _buildMainButton('Продолжить', _onContinuePressed),
      ],
    );
  }

  Widget _buildStepHeader() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Шаг 1 из 3: Создание аккаунта',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: _grey,
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: const Color(0xFFEFF4FF),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text(
                '33%',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: _blue,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: const LinearProgressIndicator(
            value: 0.33,
            minHeight: 8,
            backgroundColor: Color(0xFFF1F5F9),
            valueColor: AlwaysStoppedAnimation<Color>(_blue),
          ),
        ),
      ],
    );
  }

  Widget _buildSmsBadge() {
    return Container(
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFFE8F8F1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFA7E8CB)),
      ),
      child: const Text(
        'SMS KZ',
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          color: _green,
        ),
      ),
    );
  }

  Widget _buildStrengthBar() {
    final strength = _passwordStrength();
    final labels = ['', 'Слабый', 'Средний', 'Надёжный'];
    final colors = [Colors.grey, Colors.redAccent, Colors.orange, _green];
    final color = colors[strength];

    return Row(
      children: [
        for (int i = 1; i <= 3; i++) ...[
          Expanded(
            child: Container(
              height: 4,
              decoration: BoxDecoration(
                color: i <= strength ? color : const Color(0xFFE2E8F0),
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
          if (i < 3) const SizedBox(width: 4),
        ],
        const SizedBox(width: 10),
        Text(
          labels[strength],
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: color,
          ),
        ),
      ],
    );
  }

  Widget _buildAgreement() {
    return Row(
      children: [
        SizedBox(
          width: 24,
          height: 24,
          child: Checkbox(
            value: _agree,
            activeColor: _blue,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(6),
            ),
            onChanged: (v) => setState(() => _agree = v ?? false),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text.rich(
            TextSpan(
              style: const TextStyle(fontSize: 12, color: _grey),
              children: [
                const TextSpan(text: 'Я согласен с '),
                TextSpan(
                  text: 'Правилами сервиса',
                  style: const TextStyle(
                    color: _blue,
                    fontWeight: FontWeight.w700,
                    decoration: TextDecoration.underline,
                  ),
                ),
                const TextSpan(text: ' и обработкой данных'),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // ---------- общие мелкие части ----------

  Widget _buildLabel(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w700,
        color: Color(0xFF334155),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    bool obscure = false,
    TextInputType? keyboardType,
    Widget? suffix,
    ValueChanged<String>? onChanged,
  }) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      keyboardType: keyboardType,
      onChanged: onChanged,
      style: const TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.w600,
        color: _dark,
      ),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Color(0xFF94A3B8)),
        filled: true,
        fillColor: _fieldBg,
        suffixIcon: suffix,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 18,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: _border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: _blue, width: 1.5),
        ),
      ),
    );
  }

  Widget _buildMainButton(String text, VoidCallback onTap) {
    return SizedBox(
      height: 54,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: _blue,
          foregroundColor: Colors.white,
          elevation: 6,
          shadowColor: _blue.withOpacity(0.4),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              text,
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
            ),
            const SizedBox(width: 8),
            const Icon(Icons.arrow_forward, size: 18),
          ],
        ),
      ),
    );
  }
}
