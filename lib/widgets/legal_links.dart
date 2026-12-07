import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

const privacyPolicyUrl = 'https://apps.salaminstitute.org/privacy-policy';
const termsOfServiceUrl = 'https://apps.salaminstitute.org/terms-of-service';
const deleteAccountUrl = 'https://apps.salaminstitute.org/delete-account';

Future<void> _open(BuildContext context, String url) async {
  final ok = await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
  if (!ok && context.mounted) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(url)));
  }
}

/// "Privacy Policy · Terms of Service" row, shown on auth and account screens.
class LegalLinks extends StatelessWidget {
  final bool isAr;
  const LegalLinks({super.key, required this.isAr});

  @override
  Widget build(BuildContext context) {
    const style = TextStyle(
      fontSize: 12.5,
      color: Color(0xFF6B6C5E),
      decoration: TextDecoration.underline,
    );
    return Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        TextButton(
          onPressed: () => _open(context, privacyPolicyUrl),
          child: Text(isAr ? 'سياسة الخصوصية' : 'Privacy Policy', style: style),
        ),
        const Text('·'),
        TextButton(
          onPressed: () => _open(context, termsOfServiceUrl),
          child: Text(isAr ? 'شروط الخدمة' : 'Terms of Service', style: style),
        ),
      ],
    );
  }
}
