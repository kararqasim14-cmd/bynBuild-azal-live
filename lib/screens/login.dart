import 'package:flutter/material.dart';
import '../theme.dart';
import 'home.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  void _enter(BuildContext c) => Navigator.pushReplacement(
      c, MaterialPageRoute(builder: (_) => const HomeScreen()));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF2A1D4D), AppColors.bg],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        padding: const EdgeInsets.all(24),
        child: SafeArea(
          child: Column(
            children: [
              const Spacer(),
              ShaderMask(
                shaderCallback: (r) => gradientMain.createShader(r),
                child: const Icon(Icons.graphic_eq_rounded,
                    size: 90, color: Colors.white),
              ),
              const SizedBox(height: 12),
              const Text('Azal Live',
                  style: TextStyle(fontSize: 32, fontWeight: FontWeight.w800)),
              const SizedBox(height: 8),
              const Text('تحدث، استمع، واربح مع أصدقائك',
                  style: TextStyle(color: AppColors.textDim)),
              const Spacer(),
              TextField(
                keyboardType: TextInputType.phone,
                textDirection: TextDirection.ltr,
                decoration: InputDecoration(
                  hintText: 'رقم الهاتف',
                  hintTextDirection: TextDirection.rtl,
                  prefixIcon: const Icon(Icons.phone_rounded),
                  filled: true,
                  fillColor: AppColors.card,
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide.none),
                ),
              ),
              const SizedBox(height: 14),
              _GradBtn(text: 'تسجيل الدخول', onTap: () => _enter(context)),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: () => _enter(context),
                icon: const Icon(Icons.person_outline),
                label: const Text('الدخول كضيف'),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size.fromHeight(52),
                  side: const BorderSide(color: AppColors.primary),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)),
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}

class _GradBtn extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  const _GradBtn({required this.text, required this.onTap});
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        height: 52,
        alignment: Alignment.center,
        decoration: BoxDecoration(
            gradient: gradientMain, borderRadius: BorderRadius.circular(16)),
        child: Text(text,
            style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
      ),
    );
  }
}
