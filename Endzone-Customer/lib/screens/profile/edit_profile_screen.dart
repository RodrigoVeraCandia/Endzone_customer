import 'package:flutter/material.dart';
import 'package:country_picker/country_picker.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';
import '../../theme/app_text_styles.dart';
import '../../models/customer.dart';
import '../../data/location_data.dart';
import '../../shared/widgets/atoms/gradient_app_bar.dart';
import '../../shared/widgets/atoms/app_text_field.dart';
import '../../shared/widgets/atoms/primary_button.dart';

class EditProfileScreen extends StatefulWidget {
  final Customer customer;

  const EditProfileScreen({super.key, required this.customer});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();

  // ── Personal
  late final TextEditingController _firstName;
  late final TextEditingController _lastName;
  late final TextEditingController _phone;
  late final TextEditingController _email;

  // ── Address
  late final TextEditingController _address1;
  late final TextEditingController _address2;
  late final TextEditingController _zipcode;

  // ── Location state (pickers)
  Country? _country;
  String _selectedState = '';
  String _selectedCity  = '';

  bool _saving = false;

  List<String> get _states => _country != null ? getStates(_country!.countryCode) : [];
  List<String> get _cities => _selectedState.isNotEmpty
      ? getCities(_country!.countryCode, _selectedState)
      : [];

  @override
  void initState() {
    super.initState();
    final c = widget.customer;
    _firstName = TextEditingController(text: c.firstName);
    _lastName  = TextEditingController(text: c.lastName);
    _phone     = TextEditingController(text: c.phone);
    _email     = TextEditingController(text: c.email);
    _address1  = TextEditingController(text: c.address1);
    _address2  = TextEditingController(text: c.address2);
    _zipcode   = TextEditingController(text: c.zipcode);
    _selectedState = c.state;
    _selectedCity  = c.city;
    // Pre-select country by code if available
    if (c.country.isNotEmpty) {
      try {
        _country = CountryParser.parseCountryCode(c.country);
      } catch (_) {}
    }
  }

  @override
  void dispose() {
    _firstName.dispose();
    _lastName.dispose();
    _phone.dispose();
    _email.dispose();
    _address1.dispose();
    _address2.dispose();
    _zipcode.dispose();
    super.dispose();
  }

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

  void _openLocationSheet(
    BuildContext context, {
    required String label,
    required List<String> options,
    required String current,
    required ValueChanged<String> onChanged,
  }) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => _LocationSheet(
        label: label,
        options: options,
        currentValue: current,
        onSelected: onChanged,
      ),
    );
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    Future.delayed(const Duration(milliseconds: 500), () {
      if (!mounted) return;
      final updated = widget.customer.copyWith(
        firstName: _firstName.text.trim(),
        lastName:  _lastName.text.trim(),
        phone:     _phone.text.trim(),
        email:     _email.text.trim(),
        address1:  _address1.text.trim(),
        address2:  _address2.text.trim(),
        country:   _country?.countryCode ?? '',
        state:     _selectedState,
        city:      _selectedCity,
        zipcode:   _zipcode.text.trim(),
      );
      Navigator.of(context).pop(updated);
    });
  }

  void _showChangePassword() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => const _ChangePasswordSheet(),
    );
  }

  String? _required(String? v) =>
      (v == null || v.trim().isEmpty) ? 'This field is required' : null;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: GradientAppBar(
        centerTitle: false,
        title: Image.asset(
          'assets/images/endzone_logo_negative.png',
          height: 28,
          fit: BoxFit.contain,
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.defaultPadding),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: AppSpacing.s2),
              Text('Edit Profile', style: AppTextStyles.headlineMedium),
              const SizedBox(height: AppSpacing.s6),

              // ── Personal Information ──────────────────────
              _SectionTitle('Personal Information'),
              const SizedBox(height: AppSpacing.s3),
              Row(
                children: [
                  Expanded(
                    child: AppTextField(
                      label: 'First Name',
                      hint: 'First name',
                      controller: _firstName,
                      validator: _required,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.s3),
                  Expanded(
                    child: AppTextField(
                      label: 'Last Name',
                      hint: 'Last name',
                      controller: _lastName,
                      validator: _required,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.s4),
              AppTextField(
                label: 'Phone',
                hint: '+1 555-0000',
                controller: _phone,
                keyboardType: TextInputType.phone,
                validator: _required,
              ),
              const SizedBox(height: AppSpacing.s4),
              AppTextField(
                label: 'Email',
                hint: 'email@example.com',
                controller: _email,
                keyboardType: TextInputType.emailAddress,
                validator: _required,
              ),
              const SizedBox(height: AppSpacing.s6),

              // ── Delivery Address ──────────────────────────
              _SectionTitle('Delivery Address'),
              const SizedBox(height: AppSpacing.s3),

              // Country picker
              _PickerTile(
                label: 'Country',
                value: _country != null ? '${_country!.flagEmoji}  ${_country!.name}' : null,
                placeholder: 'Select a country',
                icon: Icons.public_outlined,
                onTap: _pickCountry,
              ),
              const SizedBox(height: AppSpacing.s4),

              // State picker
              _LocationPickerTile(
                label: 'State / Province',
                value: _selectedState,
                placeholder: 'Select or type a state',
                enabled: _country != null,
                onTap: () => _openLocationSheet(
                  context,
                  label: 'State / Province',
                  options: _states,
                  current: _selectedState,
                  onChanged: (v) => setState(() {
                    _selectedState = v;
                    _selectedCity  = '';
                  }),
                ),
              ),
              const SizedBox(height: AppSpacing.s4),

              // City picker
              _LocationPickerTile(
                label: 'City',
                value: _selectedCity,
                placeholder: 'Select or type a city',
                enabled: _country != null,
                onTap: () => _openLocationSheet(
                  context,
                  label: 'City',
                  options: _cities,
                  current: _selectedCity,
                  onChanged: (v) => setState(() => _selectedCity = v),
                ),
              ),
              const SizedBox(height: AppSpacing.s4),

              AppTextField(
                label: 'Address Line 1',
                hint: '123 Main St',
                controller: _address1,
                validator: _required,
              ),
              const SizedBox(height: AppSpacing.s4),
              AppTextField(
                label: 'Address Line 2 (optional)',
                hint: 'Apt, suite, unit…',
                controller: _address2,
              ),
              const SizedBox(height: AppSpacing.s4),
              AppTextField(
                label: 'Zipcode',
                hint: '33101',
                controller: _zipcode,
                keyboardType: TextInputType.number,
                validator: _required,
              ),
              const SizedBox(height: AppSpacing.s8),

              // ── Save ─────────────────────────────────────
              PrimaryButton(
                label: 'Save Changes',
                onPressed: _save,
                isLoading: _saving,
              ),
              const SizedBox(height: AppSpacing.s3),

              // ── Change Password ───────────────────────────
              PrimaryButton(
                label: 'Change Password',
                variant: ButtonVariant.outlined,
                onPressed: _showChangePassword,
              ),
              const SizedBox(height: AppSpacing.s6),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
//  Section title
// ─────────────────────────────────────────────
class _SectionTitle extends StatelessWidget {
  final String text;
  const _SectionTitle(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: AppTextStyles.titleMedium.copyWith(color: AppColors.textPrimary),
    );
  }
}

// ─────────────────────────────────────────────
//  Country picker tile (tappable row)
// ─────────────────────────────────────────────
class _PickerTile extends StatelessWidget {
  final String label;
  final String? value;
  final String placeholder;
  final IconData icon;
  final VoidCallback onTap;

  const _PickerTile({
    required this.label, required this.value, required this.placeholder,
    required this.icon, required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: AppTextStyles.labelSmall.copyWith(color: AppColors.greyLabel)),
        const SizedBox(height: 6),
        GestureDetector(
          onTap: onTap,
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: AppColors.surfaceContainer,
              borderRadius: BorderRadius.circular(AppSpacing.radiusDefault),
              border: Border.all(color: AppColors.outlineVariant),
            ),
            child: Row(
              children: [
                Icon(icon, size: 18, color: AppColors.greyDesc),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    value ?? placeholder,
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: value != null ? AppColors.textPrimary : AppColors.greyLight,
                    ),
                  ),
                ),
                Icon(Icons.keyboard_arrow_down_rounded, size: 20, color: AppColors.greyDesc),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────
//  State / City picker tile
// ─────────────────────────────────────────────
class _LocationPickerTile extends StatelessWidget {
  final String label;
  final String value;
  final String placeholder;
  final bool enabled;
  final VoidCallback onTap;

  const _LocationPickerTile({
    required this.label, required this.value, required this.placeholder,
    required this.enabled, required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: AppTextStyles.labelSmall.copyWith(color: AppColors.greyLabel)),
        const SizedBox(height: 6),
        GestureDetector(
          onTap: enabled ? onTap : null,
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: enabled ? AppColors.surfaceContainer
                  : AppColors.outlineVariant.withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(AppSpacing.radiusDefault),
              border: Border.all(color: AppColors.outlineVariant),
            ),
            child: Row(
              children: [
                Icon(Icons.location_on_outlined, size: 18, color: AppColors.greyDesc),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    value.isNotEmpty ? value : placeholder,
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: value.isNotEmpty ? AppColors.textPrimary : AppColors.greyLight,
                    ),
                  ),
                ),
                Icon(
                  enabled ? Icons.keyboard_arrow_down_rounded : Icons.lock_outline_rounded,
                  size: 18, color: AppColors.greyDesc,
                ),
              ],
            ),
          ),
        ),
        if (!enabled)
          Padding(
            padding: const EdgeInsets.only(top: 4, left: 4),
            child: Text('Select a country first',
                style: AppTextStyles.labelSmall.copyWith(color: AppColors.greyLight)),
          ),
      ],
    );
  }
}

// ─────────────────────────────────────────────
//  Location bottom sheet (search + custom)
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
        _filtered = widget.options.where((o) => o.toLowerCase().contains(q)).toList();
      });
    });
    if (widget.currentValue.isNotEmpty && !widget.options.contains(widget.currentValue)) {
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
              child: Text(widget.label, style: AppTextStyles.titleMedium),
            ),
            if (hasOptions) ...[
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
                      borderRadius: BorderRadius.circular(AppSpacing.radiusDefault),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: const EdgeInsets.symmetric(vertical: 10),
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
                              ? Icon(Icons.check_circle_rounded, color: AppColors.primary)
                              : null,
                          onTap: () => _select(opt),
                        )),
                    const Divider(),
                  ],
                  ListTile(
                    leading: Icon(
                      _showCustom ? Icons.edit : Icons.add_circle_outline,
                      color: AppColors.primary,
                    ),
                    title: Text(
                      _showCustom ? 'Enter custom name' : 'Type a custom name',
                      style: AppTextStyles.bodyMedium.copyWith(color: AppColors.primary),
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
                                  borderRadius: BorderRadius.circular(AppSpacing.radiusDefault),
                                  borderSide: BorderSide.none,
                                ),
                                contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 10),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primary,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(AppSpacing.radiusDefault)),
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                            ),
                            onPressed: () {
                              final v = _customCtrl.text.trim();
                              if (v.isNotEmpty) _select(v);
                            },
                            child: const Text('OK', style: TextStyle(color: Colors.white)),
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

// ─────────────────────────────────────────────
//  Change Password bottom sheet
// ─────────────────────────────────────────────
class _ChangePasswordSheet extends StatefulWidget {
  const _ChangePasswordSheet();

  @override
  State<_ChangePasswordSheet> createState() => _ChangePasswordSheetState();
}

class _ChangePasswordSheetState extends State<_ChangePasswordSheet> {
  final _formKey    = GlobalKey<FormState>();
  final _currentCtrl = TextEditingController();
  final _newCtrl    = TextEditingController();
  final _confirmCtrl = TextEditingController();

  bool _obscureCurrent = true;
  bool _obscureNew     = true;
  bool _obscureConfirm = true;
  bool _loading = false;

  @override
  void dispose() {
    _currentCtrl.dispose();
    _newCtrl.dispose();
    _confirmCtrl.dispose();
    super.dispose();
  }

  void _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);
    await Future.delayed(const Duration(milliseconds: 800));
    if (!mounted) return;
    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Password updated successfully.'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bottom = MediaQuery.of(context).viewInsets.bottom;
    return Padding(
      padding: EdgeInsets.fromLTRB(24, 0, 24, bottom + 24),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),
            Center(
              child: Container(
                width: 40, height: 4,
                decoration: BoxDecoration(
                  color: AppColors.outlineVariant,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text('Change Password', style: AppTextStyles.headlineMedium),
            const SizedBox(height: 6),
            Text(
              'Enter your current password and choose a new one.',
              style: AppTextStyles.bodySmall.copyWith(color: AppColors.greyDesc),
            ),
            const SizedBox(height: AppSpacing.s5),

            // Current password
            AppTextField(
              label: 'Current Password',
              hint: '••••••••',
              controller: _currentCtrl,
              obscureText: _obscureCurrent,
              suffixIcon: IconButton(
                icon: Icon(_obscureCurrent ? Icons.visibility_off : Icons.visibility,
                    color: AppColors.greyLight),
                onPressed: () => setState(() => _obscureCurrent = !_obscureCurrent),
              ),
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? 'Enter your current password' : null,
            ),
            const SizedBox(height: AppSpacing.s4),

            // New password
            AppTextField(
              label: 'New Password',
              hint: '••••••••',
              controller: _newCtrl,
              obscureText: _obscureNew,
              suffixIcon: IconButton(
                icon: Icon(_obscureNew ? Icons.visibility_off : Icons.visibility,
                    color: AppColors.greyLight),
                onPressed: () => setState(() => _obscureNew = !_obscureNew),
              ),
              validator: (v) {
                if (v == null || v.trim().isEmpty) return 'Enter a new password';
                if (v.trim().length < 6) return 'Minimum 6 characters';
                return null;
              },
            ),
            const SizedBox(height: AppSpacing.s4),

            // Confirm password
            AppTextField(
              label: 'Confirm New Password',
              hint: '••••••••',
              controller: _confirmCtrl,
              obscureText: _obscureConfirm,
              suffixIcon: IconButton(
                icon: Icon(_obscureConfirm ? Icons.visibility_off : Icons.visibility,
                    color: AppColors.greyLight),
                onPressed: () => setState(() => _obscureConfirm = !_obscureConfirm),
              ),
              validator: (v) {
                if (v == null || v.trim().isEmpty) return 'Confirm your new password';
                if (v.trim() != _newCtrl.text.trim()) return 'Passwords do not match';
                return null;
              },
            ),
            const SizedBox(height: AppSpacing.s6),

            PrimaryButton(
              label: 'Update Password',
              onPressed: _submit,
              isLoading: _loading,
            ),
          ],
        ),
      ),
    );
  }
}
