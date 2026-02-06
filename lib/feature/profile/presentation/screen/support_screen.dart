import 'dart:ui';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/feature/common/presentation/widget/appbar_widget.dart';

class SupportScreen extends StatelessWidget {
  const SupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEAF1F7),

      // GREEN NAVBAR
      appBar: AppbarWidget(
        title: 'सहयोग तथा समर्थन',
      ),

      body: DefaultTextStyle(
        style: const TextStyle(
          fontFamily: 'Kalimati',
          color: Colors.black,
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'हामीसँग सम्पर्क गर्नुहोस्',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Kalimati',
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'तपाईंलाई मनपर्ने माध्यम प्रयोग गरेर जुनसुकै बेला हामीसँग सम्पर्क गर्न सक्नुहुन्छ।',
                style: TextStyle(
                  fontSize: 15,
                  color: Colors.black54,
                  fontFamily: 'Kalimati',
                ),
              ),
              const SizedBox(height: 24),
              _supportSectionTitle('सम्पर्कका माध्यमहरू'),
              _supportCard(
                icon: Icons.phone,
                title: 'कल गर्नुहोस्',
                subtitle: '+977 01-4900000',
                gradientColors: [Colors.green, Colors.lightGreenAccent],
                onTap: () => _makePhoneCall('+977 01-4900000'),
              ),
              const SizedBox(height: 16),
              _supportCard(
                icon: Icons.mail_outline,
                title: 'इमेल पठाउनुहोस्',
                subtitle: 'support@gokarneshwor.gov.np',
                gradientColors: [Colors.deepOrange, Colors.orangeAccent],
                onTap: () => _sendEmail('support@gokarneshwor.gov.np'),
              ),
              const SizedBox(height: 16),
              _supportCard(
                icon: Icons.chat,
                title: 'Viber सहयोग',
                subtitle: 'Viber मार्फत च्याट गर्नुहोस्',
                gradientColors: [Colors.purple, Colors.deepPurpleAccent],
                onTap: () => _openViber(),
              ),
              const SizedBox(height: 16),
              _supportCard(
                icon: CupertinoIcons.chat_bubble,
                title: 'WhatsApp मार्फत सम्पर्क',
                subtitle: '+977 9800000000',
                gradientColors: [Colors.green, Colors.teal],
                onTap: () => _openWhatsApp('+977 9800000000'),
              ),
              const SizedBox(height: 16),
              // _supportSectionTitle('स्व–सहायता'),
              _supportCard(
                icon: Icons.help_outline,
                title: 'बारम्बार सोधिने प्रश्नहरू (FAQs)',
                subtitle: 'प्रायः सोधिने प्रश्नहरू हेर्नुहोस्',
                gradientColors: [Colors.blueAccent, Colors.lightBlue],
                onTap: () => _openFAQs(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // SECTION TITLE
  Widget _supportSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          fontFamily: 'Kalimati',
        ),
      ),
    );
  }

  // CARD WIDGET
  Widget _supportCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required List<Color> gradientColors,
    required VoidCallback onTap,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: Colors.white.withOpacity(0.8),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(2, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: gradientColors,
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Icon(icon, color: Colors.white, size: 26),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'Kalimati',
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.black54,
                      fontFamily: 'Kalimati',
                    ),
                  ),
                ],
              ),
            ),
            const Padding(
              padding: EdgeInsets.only(right: 16),
              child: Icon(Icons.chevron_right, color: Colors.grey, size: 24),
            ),
          ],
        ),
      ),
    );
  }

  // ACTIONS
  void _makePhoneCall(String phoneNumber) async {
    final Uri url = Uri(scheme: 'tel', path: phoneNumber);
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    }
  }

  void _sendEmail(String email) async {
    final Uri url = Uri(scheme: 'mailto', path: email);
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    }
  }

  void _openViber() async {
    const String viberUrl = 'viber://chat?number=+9779800000000';
    if (await canLaunchUrl(Uri.parse(viberUrl))) {
      await launchUrl(Uri.parse(viberUrl));
    }
  }

  void _openWhatsApp(String phoneNumber) async {
    final String whatsappUrl = 'https://wa.me/$phoneNumber';
    if (await canLaunchUrl(Uri.parse(whatsappUrl))) {
      await launchUrl(Uri.parse(whatsappUrl));
    }
  }

  void _openFAQs() async {
    const String faqsUrl = 'https://example.com/faqs';
    if (await canLaunchUrl(Uri.parse(faqsUrl))) {
      await launchUrl(Uri.parse(faqsUrl));
    }
  }
}
