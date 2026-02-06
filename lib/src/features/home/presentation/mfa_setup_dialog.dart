import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

enum MfaSetupStep { intro, scan, verify, backup, success }

class MfaSetupDialog extends StatefulWidget {
  final VoidCallback onComplete;

  const MfaSetupDialog({super.key, required this.onComplete});

  @override
  State<MfaSetupDialog> createState() => _MfaSetupDialogState();
}

class _MfaSetupDialogState extends State<MfaSetupDialog> {
  MfaSetupStep _step = MfaSetupStep.intro;
  bool _isLoading = false;
  String _manualEntryKey = "";
  final List<String> _backupCodes = [];
  final TextEditingController _otpController = TextEditingController();

  // Design Colors
  static const _backgroundColor = Color(0xFFF6F5F1);
  static const _foregroundColor = Color(0xFF1E1311);
  static const _mutedColor = Color(0xFF696160);
  static const _borderColor = Color(0xFFDAD7D0);
  static const _successColor = Color(0xFF22C55E);
  static const _secondaryColor = Color(0xFFEDEBE5);

  @override
  void dispose() {
    _otpController.dispose();
    super.dispose();
  }

  void _handleGetStarted() async {
    setState(() => _isLoading = true);
    // Simulate setup API call
    await Future.delayed(const Duration(seconds: 1));
    setState(() {
      _isLoading = false;
      _manualEntryKey = "ABCD-1234-EFGH-5678"; // Mock key
      _step = MfaSetupStep.scan;
    });
  }

  void _handleVerify() async {
    if (_otpController.text.length != 6) return;

    setState(() => _isLoading = true);
    // Simulate verify API call
    await Future.delayed(const Duration(seconds: 1));

    setState(() {
      _isLoading = false;
      // Mock backup codes
      _backupCodes.addAll([
        '1A2B-3C4D',
        '5E6F-7G8H',
        '9I0J-1K2L',
        '3M4N-5O6P',
        '7Q8R-9S0T',
        '1U2V-3W4X',
        '5Y6Z-7A8B',
        '9C0D-1E2F',
      ]);
      _step = MfaSetupStep.backup;
    });
  }

  void _copyToClipboard(String text, String message) {
    Clipboard.setData(ClipboardData(text: text));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), duration: const Duration(seconds: 2)),
    );
  }

  void _copyBackupCodes() {
    _copyToClipboard(
      _backupCodes.join('\n'),
      'Backup codes copied to clipboard',
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: _backgroundColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Container(
        constraints: const BoxConstraints(maxWidth: 400),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildStepIndicator(),
              const SizedBox(height: 24),
              _buildContent(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStepIndicator() {
    final steps = [
      MfaSetupStep.intro,
      MfaSetupStep.scan,
      MfaSetupStep.verify,
      MfaSetupStep.backup,
    ];
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(steps.length, (index) {
        final isActive = steps.indexOf(_step) >= index;
        return Row(
          children: [
            Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isActive ? _foregroundColor : _borderColor,
              ),
            ),
            if (index < steps.length - 1)
              Container(
                width: 24,
                height: 2,
                color: steps.indexOf(_step) > index
                    ? _foregroundColor
                    : _borderColor,
              ),
          ],
        );
      }),
    );
  }

  Widget _buildContent() {
    switch (_step) {
      case MfaSetupStep.intro:
        return _buildIntroStep();
      case MfaSetupStep.scan:
        return _buildScanStep();
      case MfaSetupStep.verify:
        return _buildVerifyStep();
      case MfaSetupStep.backup:
        return _buildBackupStep();
      case MfaSetupStep.success:
        return _buildSuccessStep();
    }
  }

  // --- Step Builders ---

  Widget _buildIntroStep() {
    return Column(
      children: [
        Container(
          height: 64,
          width: 64,
          decoration: BoxDecoration(
            color: _foregroundColor.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: const Icon(
            FontAwesomeIcons.shieldHalved,
            size: 32,
            color: _foregroundColor,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'Enable Two-Factor Authentication',
          style: GoogleFonts.playfairDisplay(
            fontSize: 24,
            fontWeight: FontWeight.w600,
            color: _foregroundColor,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 8),
        Text(
          'Add an extra layer of security to your account by requiring a verification code from your phone.',
          style: GoogleFonts.inter(fontSize: 14, color: _mutedColor),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 24),
        _buildInstructionItem(
          '1',
          'Scan QR Code',
          'Use an authenticator app to scan a QR code',
        ),
        const SizedBox(height: 12),
        _buildInstructionItem(
          '2',
          'Verify Setup',
          'Enter a code to confirm everything works',
        ),
        const SizedBox(height: 12),
        _buildInstructionItem(
          '3',
          'Save Backup Codes',
          'Store recovery codes in a safe place',
        ),
        const SizedBox(height: 24),
        SizedBox(
          width: double.infinity,
          height: 48,
          child: ElevatedButton(
            onPressed: _isLoading ? null : _handleGetStarted,
            style: ElevatedButton.styleFrom(
              backgroundColor: _foregroundColor,
              foregroundColor: _backgroundColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: _isLoading
                ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: _backgroundColor,
                    ),
                  )
                : Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Get Started',
                        style: GoogleFonts.inter(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Icon(Icons.arrow_forward, size: 16),
                    ],
                  ),
          ),
        ),
        const SizedBox(height: 12),
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          style: TextButton.styleFrom(foregroundColor: _mutedColor),
          child: Text(
            'Cancel',
            style: GoogleFonts.inter(fontWeight: FontWeight.w500),
          ),
        ),
      ],
    );
  }

  Widget _buildScanStep() {
    return Column(
      children: [
        Container(
          height: 64,
          width: 64,
          decoration: BoxDecoration(
            color: _foregroundColor.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: const Icon(Icons.qr_code, size: 32, color: _foregroundColor),
        ),
        const SizedBox(height: 16),
        Text(
          'Scan QR Code',
          style: GoogleFonts.playfairDisplay(
            fontSize: 24,
            fontWeight: FontWeight.w600,
            color: _foregroundColor,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 8),
        Text(
          'Open your authenticator app and scan the QR code below',
          style: GoogleFonts.inter(fontSize: 14, color: _mutedColor),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 24),

        // Mock QR Code placeholder
        Container(
          width: 200,
          height: 200,
          decoration: BoxDecoration(
            border: Border.all(color: _borderColor, width: 2),
            borderRadius: BorderRadius.circular(12),
            color: Colors.white,
          ),
          alignment: Alignment.center,
          child: const Icon(
            Icons.qr_code_2,
            size: 150,
            color: _foregroundColor,
          ),
        ),

        const SizedBox(height: 24),
        Text(
          "Can't scan? Enter this code manually:",
          style: GoogleFonts.inter(fontSize: 12, color: _mutedColor),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: _secondaryColor.withOpacity(0.5),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                _manualEntryKey,
                style: GoogleFonts.robotoMono(fontSize: 14, letterSpacing: 1),
              ),
              const SizedBox(width: 8),
              GestureDetector(
                onTap: () => _copyToClipboard(_manualEntryKey, 'Key copied'),
                child: const Icon(Icons.copy, size: 16, color: _mutedColor),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: () => setState(() => _step = MfaSetupStep.intro),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: _borderColor),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  foregroundColor: _foregroundColor,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.arrow_back, size: 16),
                    const SizedBox(width: 8),
                    Text('Back', style: GoogleFonts.inter()),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ElevatedButton(
                onPressed: () => setState(() => _step = MfaSetupStep.verify),
                style: ElevatedButton.styleFrom(
                  backgroundColor: _foregroundColor,
                  foregroundColor: _backgroundColor,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Continue',
                      style: GoogleFonts.inter(fontWeight: FontWeight.w500),
                    ),
                    const SizedBox(width: 8),
                    const Icon(Icons.arrow_forward, size: 16),
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildVerifyStep() {
    return Column(
      children: [
        Container(
          height: 64,
          width: 64,
          decoration: BoxDecoration(
            color: _foregroundColor.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: const Icon(
            Icons.smartphone,
            size: 32,
            color: _foregroundColor,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'Verify Setup',
          style: GoogleFonts.playfairDisplay(
            fontSize: 24,
            fontWeight: FontWeight.w600,
            color: _foregroundColor,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 8),
        Text(
          'Enter the 6-digit code from your authenticator app',
          style: GoogleFonts.inter(fontSize: 14, color: _mutedColor),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 24),
        TextField(
          controller: _otpController,
          keyboardType: TextInputType.number,
          maxLength: 6,
          textAlign: TextAlign.center,
          style: GoogleFonts.inter(
            fontSize: 24,
            letterSpacing: 8,
            fontWeight: FontWeight.w600,
          ),
          decoration: InputDecoration(
            counterText: "",
            hintText: "000000",
            hintStyle: GoogleFonts.inter(color: _borderColor),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: _borderColor),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: _foregroundColor, width: 2),
            ),
          ),
          onChanged: (_) => setState(() {}),
        ),
        const SizedBox(height: 24),
        Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: _isLoading
                    ? null
                    : () => setState(() => _step = MfaSetupStep.scan),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: _borderColor),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  foregroundColor: _foregroundColor,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.arrow_back, size: 16),
                    const SizedBox(width: 8),
                    Text('Back', style: GoogleFonts.inter()),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ElevatedButton(
                onPressed: (_isLoading || _otpController.text.length != 6)
                    ? null
                    : _handleVerify,
                style: ElevatedButton.styleFrom(
                  backgroundColor: _foregroundColor,
                  foregroundColor: _backgroundColor,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: _isLoading
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: _backgroundColor,
                        ),
                      )
                    : Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Verify',
                            style: GoogleFonts.inter(
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(width: 8),
                          const Icon(Icons.arrow_forward, size: 16),
                        ],
                      ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildBackupStep() {
    return Column(
      children: [
        Container(
          height: 64,
          width: 64,
          decoration: BoxDecoration(
            color: _foregroundColor.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: const Icon(Icons.vpn_key, size: 32, color: _foregroundColor),
        ),
        const SizedBox(height: 16),
        Text(
          'Save Backup Codes',
          style: GoogleFonts.playfairDisplay(
            fontSize: 24,
            fontWeight: FontWeight.w600,
            color: _foregroundColor,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 8),
        Text(
          'Store these codes safely. You can use them to access your account if you lose your phone.',
          style: GoogleFonts.inter(fontSize: 14, color: _mutedColor),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 24),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: _secondaryColor.withOpacity(0.3),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: _borderColor),
          ),
          child: Wrap(
            spacing: 12,
            runSpacing: 8,
            alignment: WrapAlignment.center,
            children: _backupCodes
                .map(
                  (code) => Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      code,
                      style: GoogleFonts.robotoMono(fontSize: 12),
                    ),
                  ),
                )
                .toList(),
          ),
        ),
        const SizedBox(height: 16),
        OutlinedButton(
          onPressed: _copyBackupCodes,
          style: OutlinedButton.styleFrom(
            side: const BorderSide(color: _borderColor),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            foregroundColor: _foregroundColor,
            minimumSize: const Size(double.infinity, 48),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.copy, size: 16),
              const SizedBox(width: 8),
              Text('Copy all codes', style: GoogleFonts.inter()),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.amber.withOpacity(0.1),
            border: Border.all(color: Colors.amber.shade200),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            'Important: Each backup code can only be used once. Store them securely.',
            style: GoogleFonts.inter(
              fontSize: 12,
              color: Colors.amber.shade900,
            ),
            textAlign: TextAlign.center,
          ),
        ),
        const SizedBox(height: 24),
        SizedBox(
          width: double.infinity,
          height: 48,
          child: ElevatedButton(
            onPressed: () => setState(() => _step = MfaSetupStep.success),
            style: ElevatedButton.styleFrom(
              backgroundColor: _foregroundColor,
              foregroundColor: _backgroundColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Done',
                  style: GoogleFonts.inter(fontWeight: FontWeight.w500),
                ),
                const SizedBox(width: 8),
                const Icon(Icons.arrow_forward, size: 16),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSuccessStep() {
    return Column(
      children: [
        Container(
          height: 64,
          width: 64,
          decoration: BoxDecoration(
            color: _successColor.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: const Icon(Icons.check, size: 32, color: _successColor),
        ),
        const SizedBox(height: 16),
        Text(
          'All Set!',
          style: GoogleFonts.playfairDisplay(
            fontSize: 24,
            fontWeight: FontWeight.w600,
            color: _foregroundColor,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 8),
        Text(
          'Two-factor authentication has been enabled for your account',
          style: GoogleFonts.inter(fontSize: 14, color: _mutedColor),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 24),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: _successColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: _successColor.withOpacity(0.3)),
          ),
          child: Row(
            children: [
              const Icon(
                FontAwesomeIcons.shieldHalved,
                size: 16,
                color: _successColor,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  'Your account is now protected with an additional layer of security',
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    color: Colors.green.shade900,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        SizedBox(
          width: double.infinity,
          height: 48,
          child: ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              widget.onComplete();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: _foregroundColor,
              foregroundColor: _backgroundColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: Text(
              'Done',
              style: GoogleFonts.inter(fontWeight: FontWeight.w500),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildInstructionItem(
    String number,
    String title,
    String description,
  ) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: _borderColor),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              color: _foregroundColor.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: Text(
              number,
              style: GoogleFonts.inter(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: _foregroundColor,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.inter(
                    fontWeight: FontWeight.w500,
                    color: _foregroundColor,
                  ),
                ),
                Text(
                  description,
                  style: GoogleFonts.inter(fontSize: 12, color: _mutedColor),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
