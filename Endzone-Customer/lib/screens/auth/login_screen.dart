import 'package:flutter/material.dart';
import 'package:country_picker/country_picker.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';
import '../../theme/app_text_styles.dart';
import '../../shared/widgets/atoms/primary_button.dart';
import '../../shared/widgets/atoms/app_text_field.dart';
import '../../data/location_data.dart';
import '../home/home_screen.dart';

// ─────────────────────────────────────────────
//  Auth flow: Login → Personal Details → Address
// ─────────────────────────────────────────────
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final PageController _pageCtrl = PageController(initialPage: 1);

  // ── Login fields ──
  final _loginKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController(text: 'admin@endzone.com');
  final _passCtrl  = TextEditingController(text: '123456');
  bool _obscureLogin = true;
  bool _loadingLogin = false;

  // ── Personal details fields ──
  final _personalKey  = GlobalKey<FormState>();
  final _firstNameCtrl = TextEditingController();
  final _lastNameCtrl  = TextEditingController();
  final _phoneCtrl     = TextEditingController();
  final _regEmailCtrl  = TextEditingController();
  final _regPassCtrl   = TextEditingController();
  bool _obscureReg = true;

  // ── Address fields ──
  final _addressKey   = GlobalKey<FormState>();
  final _address1Ctrl = TextEditingController();
  final _address2Ctrl = TextEditingController();
  final _zipCtrl      = TextEditingController();
  bool _loadingReg = false;

  @override
  void dispose() {
    _pageCtrl.dispose();
    for (final c in [
      _emailCtrl, _passCtrl,
      _firstNameCtrl, _lastNameCtrl, _phoneCtrl, _regEmailCtrl, _regPassCtrl,
      _address1Ctrl, _address2Ctrl, _zipCtrl,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  // ── Navigation helpers ──
  void _slideTo(int page) {
    _pageCtrl.animateToPage(
      page,
      duration: const Duration(milliseconds: 380),
      curve: Curves.easeInOut,
    );
  }

  void _goToSignUp()   => _slideTo(1);
  void _goToAddress()  => _slideTo(2);
  void _goBack()       => _pageCtrl.previousPage(
        duration: const Duration(milliseconds: 380),
        curve: Curves.easeInOut,
      );

  // ── Actions ──
  void _login() async {
    if (!_loginKey.currentState!.validate()) return;
    setState(() => _loadingLogin = true);
    await Future.delayed(const Duration(milliseconds: 800));
    if (!mounted) return;
    setState(() => _loadingLogin = false);
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const HomeScreen()),
    );
  }

  void _nextFromPersonal() {
    if (!_personalKey.currentState!.validate()) return;
    _goToAddress();
  }

  void _register() async {
    if (!_addressKey.currentState!.validate()) return;
    setState(() => _loadingReg = true);
    await Future.delayed(const Duration(milliseconds: 800));
    if (!mounted) return;
    setState(() => _loadingReg = false);
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const HomeScreen()),
    );
  }

  String? _required(String? v) =>
      v == null || v.trim().isEmpty ? 'Required field' : null;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // ── Fixed header ──
          _AuthHeader(pageCtrl: _pageCtrl, onBack: _goBack),

          // ── Sliding pages ──
          Expanded(
            child: PageView(
              controller: _pageCtrl,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                _LoginPage(
                  formKey: _loginKey,
                  emailCtrl: _emailCtrl,
                  passCtrl: _passCtrl,
                  obscure: _obscureLogin,
                  loading: _loadingLogin,
                  onToggleObscure: () => setState(() => _obscureLogin = !_obscureLogin),
                  onLogin: _login,
                  onSignUp: _goToSignUp,
                ),
                _PersonalDetailsPage(
                  formKey: _personalKey,
                  firstNameCtrl: _firstNameCtrl,
                  lastNameCtrl: _lastNameCtrl,
                  phoneCtrl: _phoneCtrl,
                  emailCtrl: _regEmailCtrl,
                  passCtrl: _regPassCtrl,
                  obscure: _obscureReg,
                  onToggleObscure: () => setState(() => _obscureReg = !_obscureReg),
                  onNext: _nextFromPersonal,
                  onGoToLogin: () => _slideTo(0),
                  required: _required,
                ),
                _AddressPage(
                  formKey: _addressKey,
                  address1Ctrl: _address1Ctrl,
                  address2Ctrl: _address2Ctrl,
                  zipCtrl: _zipCtrl,
                  loading: _loadingReg,
                  onRegister: _register,
                  onGoToLogin: () => _slideTo(0),
                  required: _required,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
//  Fixed header – shows back arrow on steps 1 & 2
// ─────────────────────────────────────────────
class _AuthHeader extends StatefulWidget {
  final PageController pageCtrl;
  final VoidCallback onBack;

  const _AuthHeader({required this.pageCtrl, required this.onBack});

  @override
  State<_AuthHeader> createState() => _AuthHeaderState();
}

class _AuthHeaderState extends State<_AuthHeader> {
  int _page = 0;

  @override
  void initState() {
    super.initState();
    widget.pageCtrl.addListener(_onPageChanged);
  }

  void _onPageChanged() {
    final p = widget.pageCtrl.page?.round() ?? 0;
    if (p != _page) setState(() => _page = p);
  }

  @override
  void dispose() {
    widget.pageCtrl.removeListener(_onPageChanged);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(gradient: AppColors.gradientBrand),
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top + AppSpacing.s4,
        bottom: AppSpacing.s6,
        left: AppSpacing.defaultPadding,
        right: AppSpacing.defaultPadding,
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Back button (visible on pages 1 & 2)
          if (_page > 0)
            Positioned(
              left: 0,
              child: IconButton(
                onPressed: widget.onBack,
                icon: const Icon(Icons.arrow_back_ios_new_rounded,
                    color: AppColors.white, size: 20),
                padding: EdgeInsets.zero,
              ),
            ),
          // Logo
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset('assets/images/endzone_logo_negative.png', height: 30),
              const SizedBox(height: AppSpacing.s1),
              Text(
                'Customer',
                style: AppTextStyles.labelMedium.copyWith(
                  color: AppColors.white.withValues(alpha: 0.7),
                  letterSpacing: 4,
                  fontSize: 14.4,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
//  Step indicator pill
// ─────────────────────────────────────────────
class _StepIndicator extends StatelessWidget {
  final int current; // 1-indexed
  final int total;

  const _StepIndicator({required this.current, required this.total});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(total, (i) {
        final active = i + 1 == current;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: active ? 24 : 8,
          height: 8,
          decoration: BoxDecoration(
            color: active ? AppColors.primary : AppColors.outlineVariant,
            borderRadius: BorderRadius.circular(4),
          ),
        );
      }),
    );
  }
}

// ─────────────────────────────────────────────
//  Page 0 – Login
// ─────────────────────────────────────────────
class _LoginPage extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController emailCtrl;
  final TextEditingController passCtrl;
  final bool obscure;
  final bool loading;
  final VoidCallback onToggleObscure;
  final VoidCallback onLogin;
  final VoidCallback onSignUp;

  const _LoginPage({
    required this.formKey, required this.emailCtrl, required this.passCtrl,
    required this.obscure, required this.loading,
    required this.onToggleObscure, required this.onLogin, required this.onSignUp,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.defaultPadding),
      child: Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: AppSpacing.s8),
            Text('Login', style: AppTextStyles.headlineLarge, textAlign: TextAlign.center),
            const SizedBox(height: AppSpacing.s2),
            Text(
              'Enter your credentials to continue',
              style: AppTextStyles.bodyMedium.copyWith(color: AppColors.greyDesc),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.s12),
            AppTextField(
              hint: 'you@example.com', label: 'Email', controller: emailCtrl,
              keyboardType: TextInputType.emailAddress,
              validator: (v) => v == null || v.isEmpty ? 'Enter your email' : null,
            ),
            const SizedBox(height: AppSpacing.s4),
            AppTextField(
              hint: '••••••••', label: 'Password', controller: passCtrl,
              obscureText: obscure,
              validator: (v) => v == null || v.isEmpty ? 'Enter your password' : null,
              suffixIcon: IconButton(
                icon: Icon(obscure ? Icons.visibility_off : Icons.visibility,
                    color: AppColors.greyLight),
                onPressed: onToggleObscure,
              ),
            ),
            const SizedBox(height: AppSpacing.s8),
            PrimaryButton(label: 'Sign In', onPressed: onLogin, isLoading: loading),
            const SizedBox(height: AppSpacing.s6),
            GestureDetector(
              onTap: onSignUp,
              child: RichText(
                text: TextSpan(
                  text: "Don't have an account? ",
                  style: AppTextStyles.bodyMedium.copyWith(color: AppColors.greyDesc),
                  children: [
                    TextSpan(
                      text: 'Sign up',
                      style: AppTextStyles.labelLarge.copyWith(color: AppColors.primary),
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

// ─────────────────────────────────────────────
//  Page 1 – Personal Details
// ─────────────────────────────────────────────
class _PersonalDetailsPage extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController firstNameCtrl, lastNameCtrl, phoneCtrl, emailCtrl, passCtrl;
  final bool obscure;
  final VoidCallback onToggleObscure;
  final VoidCallback onNext;
  final VoidCallback onGoToLogin;
  final String? Function(String?) required;

  const _PersonalDetailsPage({
    required this.formKey, required this.firstNameCtrl, required this.lastNameCtrl,
    required this.phoneCtrl, required this.emailCtrl, required this.passCtrl,
    required this.obscure, required this.onToggleObscure,
    required this.onNext, required this.onGoToLogin, required this.required,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.defaultPadding),
      child: Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: AppSpacing.s6),
            _StepIndicator(current: 1, total: 2),
            const SizedBox(height: AppSpacing.s6),
            Text('Personal details', style: AppTextStyles.headlineLarge,
                textAlign: TextAlign.center),
            const SizedBox(height: AppSpacing.s2),
            Text(
              'Tell us a bit about yourself',
              style: AppTextStyles.bodyMedium.copyWith(color: AppColors.greyDesc),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.s8),
            Row(
              children: [
                Expanded(
                  child: AppTextField(
                    hint: 'First name', label: 'First Name',
                    controller: firstNameCtrl, validator: required,
                  ),
                ),
                const SizedBox(width: AppSpacing.s3),
                Expanded(
                  child: AppTextField(
                    hint: 'Last name', label: 'Last Name',
                    controller: lastNameCtrl, validator: required,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.s4),
            AppTextField(
              hint: '+1 555-0000', label: 'Phone', controller: phoneCtrl,
              keyboardType: TextInputType.phone, validator: required,
            ),
            const SizedBox(height: AppSpacing.s4),
            AppTextField(
              hint: 'you@example.com', label: 'Email', controller: emailCtrl,
              keyboardType: TextInputType.emailAddress, validator: required,
            ),
            const SizedBox(height: AppSpacing.s4),
            AppTextField(
              hint: '••••••••', label: 'Password', controller: passCtrl,
              obscureText: obscure, validator: required,
              suffixIcon: IconButton(
                icon: Icon(obscure ? Icons.visibility_off : Icons.visibility,
                    color: AppColors.greyLight),
                onPressed: onToggleObscure,
              ),
            ),
            const SizedBox(height: AppSpacing.s4),
            Text(
              'Your information is safe and will only be used to manage your packages.',
              style: AppTextStyles.bodySmall.copyWith(color: AppColors.greyDesc),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.s8),
            PrimaryButton(label: 'Next', onPressed: onNext),
            const SizedBox(height: AppSpacing.s4),
            GestureDetector(
              onTap: onGoToLogin,
              child: RichText(
                text: TextSpan(
                  text: 'Already have an account? ',
                  style: AppTextStyles.bodyMedium.copyWith(color: AppColors.greyDesc),
                  children: [
                    TextSpan(
                      text: 'Log in',
                      style: AppTextStyles.labelLarge.copyWith(color: AppColors.primary),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.s6),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
//  Page 2 – Delivery Address (StatefulWidget)
// ─────────────────────────────────────────────
class _AddressPage extends StatefulWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController address1Ctrl, address2Ctrl, zipCtrl;
  final bool loading;
  final VoidCallback onRegister;
  final VoidCallback onGoToLogin;
  final String? Function(String?) required;

  const _AddressPage({
    required this.formKey, required this.address1Ctrl, required this.address2Ctrl,
    required this.zipCtrl,
    required this.loading, required this.onRegister, required this.onGoToLogin,
    required this.required,
  });

  @override
  State<_AddressPage> createState() => _AddressPageState();
}

class _AddressPageState extends State<_AddressPage> {
  Country? _country;
  String _selectedState = '';
  String _selectedCity  = '';

  List<String> get _states => _country != null ? getStates(_country!.countryCode) : [];
  List<String> get _cities => _selectedState.isNotEmpty
      ? getCities(_country!.countryCode, _selectedState)
      : [];

  void _pickCountry() {
    showCountryPicker(
      context: context,
      showPhoneCode: false,
      countryListTheme: CountryListThemeData(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        inputDecoration: InputDecoration(
          prefixIcon: const Icon(Icons.search),
          hintText: 'Search country',
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
      onSelect: (c) {
        setState(() {
          _country = c;
          _selectedState = '';
          _selectedCity  = '';
        });
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.defaultPadding),
      child: Form(
        key: widget.formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: AppSpacing.s6),
            _StepIndicator(current: 2, total: 2),
            const SizedBox(height: AppSpacing.s6),
            Text('Delivery address', style: AppTextStyles.headlineLarge,
                textAlign: TextAlign.center),
            const SizedBox(height: AppSpacing.s2),
            Text(
              'Where should we send your packages?',
              style: AppTextStyles.bodyMedium.copyWith(color: AppColors.greyDesc),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.s8),

            // ── Country ──
            _PickerTile(
              label: 'Country',
              value: _country != null ? '${_country!.flagEmoji}  ${_country!.name}' : null,
              placeholder: 'Select a country',
              icon: Icons.public_outlined,
              onTap: _pickCountry,
              validator: (_) => _country == null ? 'Please select a country' : null,
            ),
            const SizedBox(height: AppSpacing.s4),

            // ── State ──
            _LocationPickerField(
              label: 'State / Province',
              value: _selectedState,
              options: _states,
              placeholder: 'Select or type a state',
              enabled: _country != null,
              onChanged: (v) => setState(() { _selectedState = v; _selectedCity = ''; }),
              validator: (v) => (v == null || v.trim().isEmpty) ? 'Required field' : null,
            ),
            const SizedBox(height: AppSpacing.s4),

            // ── City ──
            _LocationPickerField(
              label: 'City',
              value: _selectedCity,
              options: _cities,
              placeholder: 'Select or type a city',
              enabled: _country != null,
              onChanged: (v) => setState(() => _selectedCity = v),
              validator: (v) => (v == null || v.trim().isEmpty) ? 'Required field' : null,
            ),
            const SizedBox(height: AppSpacing.s4),

            // ── Address Line 1 ──
            AppTextField(
              hint: 'Street and number', label: 'Address Line 1',
              controller: widget.address1Ctrl, validator: widget.required,
            ),
            const SizedBox(height: AppSpacing.s4),
            AppTextField(
              hint: 'Apt, Suite, etc. (optional)', label: 'Address Line 2',
              controller: widget.address2Ctrl,
            ),
            const SizedBox(height: AppSpacing.s4),

            // ── Zipcode ──
            AppTextField(
              hint: 'ZIP / Postal code', label: 'Zipcode',
              controller: widget.zipCtrl,
              keyboardType: TextInputType.number,
              validator: widget.required,
            ),

            const SizedBox(height: AppSpacing.s8),
            PrimaryButton(
              label: 'Create Account',
              onPressed: widget.onRegister,
              isLoading: widget.loading,
            ),
            const SizedBox(height: AppSpacing.s4),
            GestureDetector(
              onTap: widget.onGoToLogin,
              child: RichText(
                text: TextSpan(
                  text: 'Already have an account? ',
                  style: AppTextStyles.bodyMedium.copyWith(color: AppColors.greyDesc),
                  children: [
                    TextSpan(
                      text: 'Log in',
                      style: AppTextStyles.labelLarge.copyWith(color: AppColors.primary),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.s6),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
//  Tappable picker tile (Country)
// ─────────────────────────────────────────────
class _PickerTile extends FormField<String> {
  _PickerTile({
    required String label,
    required String? value,
    required String placeholder,
    required IconData icon,
    required VoidCallback onTap,
    super.validator,
  }) : super(
          initialValue: value,
          builder: (field) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label,
                    style: AppTextStyles.labelSmall
                        .copyWith(color: AppColors.greyLabel)),
                const SizedBox(height: 6),
                GestureDetector(
                  onTap: onTap,
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 14),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceContainer,
                      borderRadius:
                          BorderRadius.circular(AppSpacing.radiusDefault),
                      border: Border.all(
                        color: field.hasError
                            ? AppColors.red
                            : AppColors.outlineVariant,
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(icon, size: 18, color: AppColors.greyDesc),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            value ?? placeholder,
                            style: AppTextStyles.bodyMedium.copyWith(
                              color: value != null
                                  ? AppColors.textPrimary
                                  : AppColors.greyLight,
                            ),
                          ),
                        ),
                        Icon(Icons.keyboard_arrow_down_rounded,
                            size: 20, color: AppColors.greyDesc),
                      ],
                    ),
                  ),
                ),
                if (field.hasError)
                  Padding(
                    padding: const EdgeInsets.only(top: 4, left: 4),
                    child: Text(field.errorText!,
                        style: AppTextStyles.labelSmall
                            .copyWith(color: AppColors.red)),
                  ),
              ],
            );
          },
        );
}

// ─────────────────────────────────────────────
//  Location picker: list + custom text option
// ─────────────────────────────────────────────
class _LocationPickerField extends StatelessWidget {
  final String label;
  final String value;
  final List<String> options;
  final String placeholder;
  final bool enabled;
  final ValueChanged<String> onChanged;
  final FormFieldValidator<String>? validator;

  const _LocationPickerField({
    required this.label,
    required this.value,
    required this.options,
    required this.placeholder,
    required this.enabled,
    required this.onChanged,
    this.validator,
  });

  void _openSheet(BuildContext context) {
    if (!enabled) return;
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => _LocationSheet(
        label: label,
        options: options,
        currentValue: value,
        onSelected: onChanged,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return FormField<String>(
      initialValue: value,
      validator: validator,
      builder: (field) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label,
                style: AppTextStyles.labelSmall
                    .copyWith(color: AppColors.greyLabel)),
            const SizedBox(height: 6),
            GestureDetector(
              onTap: () => _openSheet(context),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                    horizontal: 16, vertical: 14),
                decoration: BoxDecoration(
                  color: enabled
                      ? AppColors.surfaceContainer
                      : AppColors.outlineVariant.withValues(alpha: 0.3),
                  borderRadius:
                      BorderRadius.circular(AppSpacing.radiusDefault),
                  border: Border.all(
                    color: field.hasError
                        ? AppColors.red
                        : AppColors.outlineVariant,
                  ),
                ),
                child: Row(
                  children: [
                    Icon(Icons.location_on_outlined,
                        size: 18, color: AppColors.greyDesc),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        value.isNotEmpty ? value : placeholder,
                        style: AppTextStyles.bodyMedium.copyWith(
                          color: value.isNotEmpty
                              ? AppColors.textPrimary
                              : AppColors.greyLight,
                        ),
                      ),
                    ),
                    Icon(
                      enabled
                          ? Icons.keyboard_arrow_down_rounded
                          : Icons.lock_outline_rounded,
                      size: 18,
                      color: AppColors.greyDesc,
                    ),
                  ],
                ),
              ),
            ),
            if (!enabled)
              Padding(
                padding: const EdgeInsets.only(top: 4, left: 4),
                child: Text('Select a country first',
                    style: AppTextStyles.labelSmall
                        .copyWith(color: AppColors.greyLight)),
              ),
            if (field.hasError)
              Padding(
                padding: const EdgeInsets.only(top: 4, left: 4),
                child: Text(field.errorText!,
                    style: AppTextStyles.labelSmall
                        .copyWith(color: AppColors.red)),
              ),
          ],
        );
      },
    );
  }
}

// ─────────────────────────────────────────────
//  Bottom sheet: search list + custom option
// ─────────────────────────────────────────────
class _LocationSheet extends StatefulWidget {
  final String label;
  final List<String> options;
  final String currentValue;
  final ValueChanged<String> onSelected;

  const _LocationSheet({
    required this.label, required this.options,
    required this.currentValue, required this.onSelected,
  });

  @override
  State<_LocationSheet> createState() => _LocationSheetState();
}

class _LocationSheetState extends State<_LocationSheet> {
  final _searchCtrl = TextEditingController();
  final _customCtrl = TextEditingController();
  List<String> _filtered = [];
  bool _showCustom = false;

  @override
  void initState() {
    super.initState();
    _filtered = widget.options;
    _searchCtrl.addListener(() {
      final q = _searchCtrl.text.toLowerCase();
      setState(() {
        _filtered = widget.options
            .where((o) => o.toLowerCase().contains(q))
            .toList();
      });
    });
    // Pre-fill custom field if current value not in list
    if (widget.currentValue.isNotEmpty &&
        !widget.options.contains(widget.currentValue)) {
      _showCustom = true;
      _customCtrl.text = widget.currentValue;
    }
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    _customCtrl.dispose();
    super.dispose();
  }

  void _select(String value) {
    widget.onSelected(value);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final hasOptions = widget.options.isNotEmpty;
    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.65,
      maxChildSize: 0.92,
      builder: (_, scrollCtrl) {
        return Column(
          children: [
            // Handle
            const SizedBox(height: 10),
            Container(
              width: 40, height: 4,
              decoration: BoxDecoration(
                color: AppColors.outlineVariant,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: Text(widget.label,
                  style: AppTextStyles.titleMedium),
            ),
            if (hasOptions) ...[
              // Search box
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: TextField(
                  controller: _searchCtrl,
                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.search, size: 20),
                    hintText: 'Search...',
                    filled: true,
                    fillColor: AppColors.surfaceContainer,
                    border: OutlineInputBorder(
                      borderRadius:
                          BorderRadius.circular(AppSpacing.radiusDefault),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding:
                        const EdgeInsets.symmetric(vertical: 10),
                  ),
                ),
              ),
              const SizedBox(height: 8),
            ],
            Expanded(
              child: ListView(
                controller: scrollCtrl,
                children: [
                  if (hasOptions) ...[
                    ..._filtered.map((opt) => ListTile(
                          title: Text(opt, style: AppTextStyles.bodyMedium),
                          trailing: opt == widget.currentValue
                              ? Icon(Icons.check_circle_rounded,
                                  color: AppColors.primary)
                              : null,
                          onTap: () => _select(opt),
                        )),
                    const Divider(),
                  ],
                  // Custom option
                  ListTile(
                    leading: Icon(
                      _showCustom ? Icons.edit : Icons.add_circle_outline,
                      color: AppColors.primary,
                    ),
                    title: Text(
                      _showCustom ? 'Enter custom name' : 'Type a custom name',
                      style: AppTextStyles.bodyMedium
                          .copyWith(color: AppColors.primary),
                    ),
                    onTap: () => setState(() => _showCustom = !_showCustom),
                  ),
                  if (_showCustom)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                      child: Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: _customCtrl,
                              autofocus: true,
                              decoration: InputDecoration(
                                hintText: 'Custom ${widget.label.toLowerCase()}',
                                filled: true,
                                fillColor: AppColors.surfaceContainer,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(
                                      AppSpacing.radiusDefault),
                                  borderSide: BorderSide.none,
                                ),
                                contentPadding:
                                    const EdgeInsets.symmetric(
                                        horizontal: 12, vertical: 10),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primary,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(
                                    AppSpacing.radiusDefault)),
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 12),
                            ),
                            onPressed: () {
                              final v = _customCtrl.text.trim();
                              if (v.isNotEmpty) _select(v);
                            },
                            child: const Text('OK',
                                style: TextStyle(color: Colors.white)),
                          ),
                        ],
                      ),
                    ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

