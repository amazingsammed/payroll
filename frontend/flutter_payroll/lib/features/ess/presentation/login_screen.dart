import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/ess_controllers.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late final AuthController controller;
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _emailController;
  late final TextEditingController _passwordController;
  bool _obscure = true;

  @override
  void initState() {
    super.initState();
    controller = Get.isRegistered<AuthController>() ? Get.find<AuthController>() : Get.put(AuthController());
    _emailController = TextEditingController(text: controller.email.value);
    _passwordController = TextEditingController(text: controller.password.value);
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    final success = await controller.login();
    if (success && mounted) {
      Get.offAllNamed('/home');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 24),
                  Row(
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(color: const Color(0xFF047857), borderRadius: BorderRadius.circular(14)),
                        alignment: Alignment.center,
                        child: const Text('A', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w800)),
                      ),
                      const SizedBox(width: 12),
                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Acme Payroll', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: Color(0xFF0F172A))),
                          Text('Employee self service', style: TextStyle(fontSize: 11, color: Color(0xFF64748B), letterSpacing: 0.6)),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 36),
                  const Text('Welcome back', style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800, color: Color(0xFF0F172A))),
                  const SizedBox(height: 6),
                  const Text('Sign in to view payslips, leave, attendance and timesheets.', style: TextStyle(fontSize: 13, color: Color(0xFF64748B), height: 1.4)),
                  const SizedBox(height: 24),
                  Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        TextFormField(
                          controller: _emailController,
                          onChanged: (value) => controller.email.value = value,
                          keyboardType: TextInputType.emailAddress,
                          decoration: const InputDecoration(labelText: 'Work email', prefixIcon: Icon(Icons.mail_outline)),
                          validator: (value) => value == null || !value.contains('@') ? 'Enter a valid email' : null,
                        ),
                        const SizedBox(height: 14),
                        TextFormField(
                          controller: _passwordController,
                          onChanged: (value) => controller.password.value = value,
                          obscureText: _obscure,
                          decoration: InputDecoration(
                            labelText: 'Password',
                            prefixIcon: const Icon(Icons.lock_outline),
                            suffixIcon: IconButton(
                              icon: Icon(_obscure ? Icons.visibility_outlined : Icons.visibility_off_outlined),
                              onPressed: () => setState(() => _obscure = !_obscure),
                            ),
                          ),
                          validator: (value) => value == null || value.length < 8 ? 'Password must be at least 8 characters' : null,
                        ),
                        const SizedBox(height: 16),
                        Obx(() => controller.error.value == null
                            ? const SizedBox.shrink()
                            : Container(
                                margin: const EdgeInsets.only(bottom: 12),
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(color: const Color(0xFFFFF1F2), borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFFECDD3))),
                                child: Text(controller.error.value!, style: const TextStyle(color: Color(0xFFBE123C), fontSize: 12)),
                              )),
                        Obx(() => FilledButton(
                              onPressed: controller.loading.value ? null : _submit,
                              child: controller.loading.value
                                  ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                                  : const Text('Sign in'),
                            )),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14), border: Border.all(color: const Color(0xFFE2E8F0))),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('DEMO ACCOUNTS', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, letterSpacing: 0.8, color: Color(0xFF94A3B8))),
                        SizedBox(height: 8),
                        Text('Employee · ama.mensah@samtech.com', style: TextStyle(fontSize: 12, color: Color(0xFF334155))),
                        Text('Payroll · payroll@samtech.com', style: TextStyle(fontSize: 12, color: Color(0xFF334155))),
                        Text('Password · Password@123', style: TextStyle(fontSize: 12, color: Color(0xFF334155))),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.shield_outlined, size: 14, color: Color(0xFF94A3B8)),
                      SizedBox(width: 6),
                      Flexible(child: Text('Secure token session · payroll approvals remain server-authorised', style: TextStyle(fontSize: 10, color: Color(0xFF94A3B8)))),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
