import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';
import '../../theme/app_text_styles.dart';
import '../../shared/widgets/atoms/gradient_app_bar.dart';
import '../../shared/widgets/atoms/primary_button.dart';
import '../../shared/widgets/atoms/app_text_field.dart';
import '../home/home_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _firstNameCtrl = TextEditingController();
  final _lastNameCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  final _address1Ctrl = TextEditingController();
  final _address2Ctrl = TextEditingController();
  final _cityCtrl = TextEditingController();
  final _stateCtrl = TextEditingController();
  final _zipcodeCtrl = TextEditingController();
  bool _obscure = true;
  bool _loading = false;

  @override
  void dispose() {
    for (final c in [
      _firstNameCtrl, _lastNameCtrl, _phoneCtrl, _emailCtrl, _passCtrl,
      _address1Ctrl, _address2Ctrl, _cityCtrl, _stateCtrl, _zipcodeCtrl,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  void _register() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);
    await Future.delayed(const Duration(milliseconds: 800));
    if (!mounted) return;
    setState(() => _loading = false);
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const HomeScreen()),
      (_) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: GradientAppBar(
        title: Image.asset('assets/images/endzone_logo_negative.png', height: 28),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.defaultPadding),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: AppSpacing.s4),
              _SectionTitle(title: 'Personal Information'),
              const SizedBox(height: AppSpacing.s4),
              Row(
                children: [
                  Expanded(
                    child: AppTextField(
                      hint: 'First name',
                      label: 'First Name',
                      controller: _firstNameCtrl,
                      validator: _required,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.s3),
                  Expanded(
                    child: AppTextField(
                      hint: 'Last name',
                      label: 'Last Name',
                      controller: _lastNameCtrl,
                      validator: _required,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.s4),
              AppTextField(
                hint: '+1 555-0000',
                label: 'Phone',
                controller: _phoneCtrl,
                keyboardType: TextInputType.phone,
                validator: _required,
              ),
              const SizedBox(height: AppSpacing.s4),
              AppTextField(
                hint: 'you@example.com',
                label: 'Email',
                controller: _emailCtrl,
                keyboardType: TextInputType.emailAddress,
                validator: _required,
              ),
              const SizedBox(height: AppSpacing.s4),
              AppTextField(
                hint: '••••••••',
                label: 'Password',
                controller: _passCtrl,
                obscureText: _obscure,
                validator: _required,
                suffixIcon: IconButton(
                  icon: Icon(
                    _obscure ? Icons.visibility_off : Icons.visibility,
                    color: AppColors.greyLight,
                  ),
                  onPressed: () => setState(() => _obscure = !_obscure),
                ),
              ),
              const SizedBox(height: AppSpacing.s6),
              _SectionTitle(title: 'Delivery Address'),
              const SizedBox(height: AppSpacing.s4),
              AppTextField(
                hint: 'Street and number',
                label: 'Address Line 1',
                controller: _address1Ctrl,
                validator: _required,
              ),
              const SizedBox(height: AppSpacing.s4),
              AppTextField(
                hint: 'Apt, Suite, etc. (optional)',
                label: 'Address Line 2',
                controller: _address2Ctrl,
              ),
              const SizedBox(height: AppSpacing.s4),
              AppTextField(
                hint: 'City',
                label: 'City',
                controller: _cityCtrl,
                validator: _required,
              ),
              const SizedBox(height: AppSpacing.s4),
              Row(
                children: [
                  Expanded(
                    child: AppTextField(
                      hint: 'State',
                      label: 'State',
                      controller: _stateCtrl,
                      validator: _required,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.s3),
                  Expanded(
                    child: AppTextField(
                      hint: 'ZIP',
                      label: 'Zipcode',
                      controller: _zipcodeCtrl,
                      keyboardType: TextInputType.number,
                      validator: _required,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.s8),
              PrimaryButton(
                label: 'Create Account',
                onPressed: _register,
                isLoading: _loading,
              ),
              const SizedBox(height: AppSpacing.s6),
            ],
          ),
        ),
      ),
    );
  }

  String? _required(String? v) =>
      v == null || v.trim().isEmpty ? 'Required field' : null;
}

class _SectionTitle extends StatelessWidget {
  final String title;

  const _SectionTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: AppTextStyles.titleMedium),
        const SizedBox(height: AppSpacing.s1),
        Container(
          width: 40,
          height: 2,
          decoration: const BoxDecoration(gradient: AppColors.gradientBrandHorizontal),
        ),
      ],
    );
  }
}
