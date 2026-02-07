import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/types/result.dart';
import 'package:flutter_mobile_app_starter_template/src/features/home/data/repositories/security_repository.dart';

class MfaDisableDialog extends ConsumerStatefulWidget {
  final VoidCallback onDisable;

  const MfaDisableDialog({super.key, required this.onDisable});

  @override
  ConsumerState<MfaDisableDialog> createState() => _MfaDisableDialogState();
}

class _MfaDisableDialogState extends ConsumerState<MfaDisableDialog> {
  final TextEditingController _codeController = TextEditingController();
  bool _isLoading = false;

  // Design Colors
  static const _backgroundColor = Color(0xFFF6F5F1);
  static const _foregroundColor = Color(0xFF1E1311);
  static const _mutedColor = Color(0xFF696160);
  static const _borderColor = Color(0xFFDAD7D0);
  static const _destructiveColor = Color(0xFFEF4444); // Red-500 equivalent

  @override
  void dispose() {
    _codeController.dispose();
    super.dispose();
  }

  bool get _isValid {
    final code = _codeController.text.trim().replaceAll('-', '');
    // Check for 6 digits OR 8 chars (alphanumeric)
    final isSixDigits = RegExp(r'^\d{6}$').hasMatch(code);
    final isEightChars = RegExp(r'^[A-Za-z0-9]{8}$').hasMatch(code);
    return isSixDigits || isEightChars;
  }

  void _handleDisable() async {
    if (!_isValid) return;

    setState(() => _isLoading = true);

    final code = _codeController.text.trim().replaceAll('-', '');
    final result = await ref.read(securityRepositoryProvider).disableMfa(code);

    if (!mounted) return;

    switch (result) {
      case Ok():
        // await ref.read(authRepositoryProvider).setMfaEnabled(false); // Done in repo
        if (!mounted) return;
        widget.onDisable();
        Navigator.of(context).pop();
      case Failure(:final error):
        setState(() => _isLoading = false);
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(error.toString())));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: _backgroundColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Icon
            Container(
              height: 48,
              width: 48,
              decoration: BoxDecoration(
                color: _destructiveColor.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: const Icon(
                Icons.gpp_bad_outlined, // Replacing ShieldOff
                size: 24,
                color: _destructiveColor,
              ),
            ),
            const SizedBox(height: 16),

            // Header
            Text(
              'Disable Two-Factor Authentication?',
              style: GoogleFonts.playfairDisplay(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: _foregroundColor,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              'Enter your 6-digit authenticator code or 8-character backup code to confirm.',
              style: GoogleFonts.inter(fontSize: 14, color: _mutedColor),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),

            // Input
            TextField(
              controller: _codeController,
              textAlign: TextAlign.center,
              style: GoogleFonts.robotoMono(
                fontSize: 16,
                letterSpacing: 2,
                fontWeight: FontWeight.w500,
              ),
              decoration: InputDecoration(
                hintText: 'CODE',
                hintStyle: GoogleFonts.robotoMono(
                  color: _mutedColor.withValues(alpha: 0.5),
                ),
                contentPadding: const EdgeInsets.symmetric(vertical: 14),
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
              ),
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 24),

            // Actions
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: _isLoading
                        ? null
                        : () => Navigator.of(context).pop(),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: _borderColor),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      foregroundColor: _foregroundColor,
                    ),
                    child: Text('Cancel', style: GoogleFonts.inter()),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: (_isLoading || !_isValid)
                        ? null
                        : _handleDisable,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _destructiveColor,
                      foregroundColor: Colors.white,
                      disabledBackgroundColor: _destructiveColor.withValues(
                        alpha: 0.5,
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: _isLoading
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : Text(
                            'Disable',
                            style: GoogleFonts.inter(
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
