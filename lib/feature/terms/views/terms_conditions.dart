import 'package:flutter/material.dart';

class TermsConditions extends StatefulWidget {
  const TermsConditions({super.key});

  @override
  State<TermsConditions> createState() => _TermsConditionsState();
}

class _TermsConditionsState extends State<TermsConditions> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Terms & Conditions'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 12.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _sectionTitle('1. Introduction'),
                const SizedBox(height: 8),
                const Text(
                  'Welcome to SY Global Group. By accessing or using our website and services ("Services"), you agree to be bound by these Terms & Conditions ("Terms"). Please read them carefully before using any of our Services.',
                  style: TextStyle(fontSize: 12),
                ),

                const SizedBox(height: 12),
                _sectionTitle('2. Definitions'),
                const SizedBox(height: 8),
                const Text(
                  '- “We”, “Us”, “Our”: refers to SY Global Group.\n'
                  '- “You”, “Your”: refers to any user of our Services.\n'
                  '- “Site”: means syglobalgroup.com and all related pages, apps, or platforms.\n'
                  '- “Content”: includes text, images, graphics, videos, logos, trademarks, software.\n',
                  style: TextStyle(fontSize: 12),
                ),

                const SizedBox(height: 12),
                _sectionTitle('3. Use of Services'),
                const SizedBox(height: 8),
                const Text(
                  'You agree to use our Services only for lawful purposes, and in compliance with all applicable laws and regulations. You shall not:\n'
                  '• Use the Services in a way that violates any third-party rights (copyright, trademark, privacy, etc.)\n'
                  '• Interfere with or disrupt the integrity or performance of the Services or third-party data\n'
                  '• Attempt unauthorized access to any part of our system\n',
                  style: TextStyle(fontSize: 12),
                ),

                const SizedBox(height: 12),
                _sectionTitle('4. Intellectual Property'),
                const SizedBox(height: 8),
                const Text(
                  'All content, features, and functionality on the Site are owned by SY Global Group or its licensors. You may not reproduce, modify, distribute, or publically display any of our intellectual property without our prior written consent.',
                  style: TextStyle(fontSize: 12),
                ),

                const SizedBox(height: 12),
                _sectionTitle('5. Privacy & Data Protection'),
                const SizedBox(height: 8),
                const Text(
                  'We respect your privacy and are committed to protecting your personal data. Our use of your information is governed by our Privacy Policy. You consent to the collection, use, and disclosure of your data as described therein.',
                  style: TextStyle(fontSize: 12),
                ),

                const SizedBox(height: 12),
                _sectionTitle('6. Disclaimers & Limitation of Liability'),
                const SizedBox(height: 8),
                const Text(
                  '• We provide the Services “as is” without any warranties of any kind, whether express or implied.\n'
                  '• We do not guarantee the Site will be error-free, uninterrupted, or entirely secure.\n'
                  '• To the fullest extent permitted by law, SY Global Group will not be liable for any indirect, incidental, special or consequential damages arising out of or relating to your use of the Services.\n',
                  style: TextStyle(fontSize: 12),
                ),

                const SizedBox(height: 12),
                _sectionTitle('7. Changes to Terms'),
                const SizedBox(height: 8),
                const Text(
                  'We may update or modify these Terms at any time. When changes are made, we will post the updated Terms with a new “Last updated” date. Continued use of the Services after changes implies that you accept the updated Terms.',
                  style: TextStyle(fontSize: 12),
                ),

                const SizedBox(height: 12),
                _sectionTitle('8. Governing Law & Jurisdiction'),
                const SizedBox(height: 8),
                const Text(
                  'These Terms shall be governed by the laws of [Your Country/State]. Any dispute arising out of or relating to these Terms shall be subject to the exclusive jurisdiction of the courts in [City, Country].',
                  style: TextStyle(fontSize: 12),
                ),

                const SizedBox(height: 12),
                _sectionTitle('9. Severability'),
                const SizedBox(height: 8),
                const Text(
                  'If any provision of these Terms is found to be invalid, illegal or unenforceable by a court, that provision shall be severed or modified so as to be enforceable, and the rest of the Terms shall remain in full force and effect.',
                  style: TextStyle(fontSize: 12),
                ),

                const SizedBox(height: 12),
                _sectionTitle('10. Contact Information'),
                const SizedBox(height: 8),
                const Text(
                  'If you have any questions about these Terms, please contact us at:\n\n'
                  'SY Global Group\n'
                  'Email: contact@syglobalgroup.com\n'
                  'Address: [Office Address]\n',
                  style: TextStyle(fontSize: 12),
                ),

                const SizedBox(height: 24),
                // optional: last updated
                const Center(
                  child: Text(
                    'Last updated: 21 September 2025',
                    style: TextStyle(color: Colors.grey, fontSize: 14),
                  ),
                ),
                const SizedBox(height: 32),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.bold,
        color: Colors.black, // pick any accent color
      ),
    );
  }
}
