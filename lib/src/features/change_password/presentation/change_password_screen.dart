import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'change_password_controller.dart';

class ChangePasswordScreen extends ConsumerStatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  ConsumerState<ChangePasswordScreen> createState() =>
      _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends ConsumerState<ChangePasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _currentPasswordController = TextEditingController();
  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _obscureCurrent = true;
  bool _obscureNew = true;
  bool _obscureConfirm = true;
  bool _showRequirements = false;

  // Design Colors
  static const _backgroundColor = Color(0xFFF6F5F1);
  static const _foregroundColor = Color(0xFF1E1311);
  static const _mutedColor = Color(0xFF696160);
  static const _borderColor = Color(0xFFDAD7D0);
  static const _inputFillColor = Color(0xFFFCFCF9);
  static const _successColor = Color(0xFF16A34A);

  @override
  void dispose() {
    _currentPasswordController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _handleChangePassword() async {
    if (!_formKey.currentState!.validate() || !_areRequirementsMet) return;

    if (_newPasswordController.text != _confirmPasswordController.text) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('New passwords do not match'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    final success = await ref
        .read(changePasswordControllerProvider.notifier)
        .changePassword(
          currentPassword: _currentPasswordController.text,
          newPassword: _newPasswordController.text,
        );

    if (success && mounted) {
      Navigator.of(context).pop(); // Go back to dashboard/settings
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Password changed successfully'),
          backgroundColor: _successColor,
        ),
      );
    } else if (mounted) {
      final error = ref.read(changePasswordControllerProvider).error;
      if (error != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(error.toString().replaceAll('Exception: ', '')),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  bool get _areRequirementsMet {
    final password = _newPasswordController.text;
    return password.length >= 8 &&
        RegExp(r'[A-Z]').hasMatch(password) &&
        RegExp(r'[a-z]').hasMatch(password) &&
        RegExp(r'[0-9]').hasMatch(password);
  }

  @override
  Widget build(BuildContext context) {
    final isLoading = ref.watch(changePasswordControllerProvider).isLoading;

    return Scaffold(
      backgroundColor: _backgroundColor,
      appBar: AppBar(
        backgroundColor: _backgroundColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: _foregroundColor),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          'Change Password',
          style: GoogleFonts.playfairDisplay(
            color: _foregroundColor,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Update your password securely.',
                  style: GoogleFonts.inter(fontSize: 14, color: _mutedColor),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 32),

                // Current Password
                _buildLabel('Current Password'),
                const SizedBox(height: 8),
                _buildPasswordField(
                  controller: _currentPasswordController,
                  obscureText: _obscureCurrent,
                  hintText: 'Enter current password',
                  onToggleVisibility: () {
                    setState(() => _obscureCurrent = !_obscureCurrent);
                  },
                ),
                const SizedBox(height: 24),

                // New Password
                _buildLabel('New Password'),
                const SizedBox(height: 8),
                Focus(
                  onFocusChange: (hasFocus) {
                    setState(() {
                      if (hasFocus) _showRequirements = true;
                    });
                  },
                  child: _buildPasswordField(
                    controller: _newPasswordController,
                    obscureText: _obscureNew,
                    hintText: 'Enter new password',
                    onToggleVisibility: () {
                      setState(() => _obscureNew = !_obscureNew);
                    },
                    onChanged: (_) => setState(() {}),
                  ),
                ),

                // Requirements
                if (_showRequirements) ...[
                  const SizedBox(height: 12),
                  _buildRequirementsCard(),
                ],

                const SizedBox(height: 24),

                // Confirm New Password
                _buildLabel('Confirm New Password'),
                const SizedBox(height: 8),
                _buildPasswordField(
                  controller: _confirmPasswordController,
                  obscureText: _obscureConfirm,
                  hintText: 'Confirm new password',
                  onToggleVisibility: () {
                    setState(() => _obscureConfirm = !_obscureConfirm);
                  },
                  validator: (value) {
                    if (value != _newPasswordController.text) {
                      return 'Passwords do not match';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 32),

                // Save Button
                SizedBox(
                  height: 48,
                  child: ElevatedButton(
                    onPressed: (isLoading || !_areRequirementsMet)
                        ? null
                        : _handleChangePassword,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _foregroundColor,
                      foregroundColor: _backgroundColor,
                      disabledBackgroundColor: _foregroundColor.withValues(
                        alpha: 0.5,
                      ),
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: isLoading
                        ? SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(
                                _backgroundColor,
                              ),
                            ),
                          )
                        : Text(
                            'Update Password',
                            style: GoogleFonts.inter(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Text(
      text,
      style: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: _foregroundColor,
      ),
    );
  }

  Widget _buildPasswordField({
    required TextEditingController controller,
    required bool obscureText,
    required String hintText,
    required VoidCallback onToggleVisibility,
    void Function(String)? onChanged,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      onChanged: onChanged,
      style: GoogleFonts.inter(color: _foregroundColor),
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: GoogleFonts.inter(color: _mutedColor),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        filled: true,
        fillColor: _inputFillColor,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: _borderColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: _borderColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: _foregroundColor),
        ),
        suffixIcon: IconButton(
          icon: Icon(
            obscureText
                ? Icons.visibility_outlined
                : Icons.visibility_off_outlined,
            color: _mutedColor,
          ),
          onPressed: onToggleVisibility,
        ),
      ),
      validator:
          validator ??
          (value) {
            if (value == null || value.isEmpty) {
              return 'This field is required';
            }
            return null;
          },
    );
  }

  Widget _buildRequirementsCard() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFEDEBE5).withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          _buildRequirement("At least 8 characters", (p) => p.length >= 8),
          _buildRequirement(
            "One uppercase letter",
            (p) => RegExp(r'[A-Z]').hasMatch(p),
          ),
          _buildRequirement(
            "One lowercase letter",
            (p) => RegExp(r'[a-z]').hasMatch(p),
          ),
          _buildRequirement("One number", (p) => RegExp(r'[0-9]').hasMatch(p)),
        ],
      ),
    );
  }

  Widget _buildRequirement(String label, bool Function(String) test) {
    final isMet = test(_newPasswordController.text);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2.0),
      child: Row(
        children: [
          Icon(
            isMet ? Icons.check : Icons.close,
            size: 14,
            color: isMet ? _successColor : _mutedColor,
          ),
          const SizedBox(width: 6),
          Text(
            label,
            style: GoogleFonts.inter(
              fontSize: 12,
              color: isMet ? _successColor : _mutedColor,
            ),
          ),
        ],
      ),
    );
  }
}
