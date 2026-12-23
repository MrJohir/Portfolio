import 'package:flutter/foundation.dart';
import 'package:url_launcher/url_launcher.dart';

/// Universal URL launcher helper that works on all platforms
/// Handles https, http, tel, mailto, and other URL schemes
class UrlLauncherHelper {
  UrlLauncherHelper._();

  static const Set<String> _sameTabSchemes = {'mailto', 'tel', 'sms'};

  /// Launch any URL (https, http, tel, mailto, etc.)
  /// Works on Web, iOS, and Android
  static Future<bool> launch(String url) async {
    // Skip invalid URLs
    if (url.isEmpty || url == '#') {
      debugPrint('URL Launch: Skipping invalid URL: $url');
      return false;
    }

    try {
      final uri = Uri.parse(url);
      debugPrint('URL Launch: Attempting to launch: $url');

      // For mobile platforms, we need to use externalApplication mode
      // This ensures the URL opens in the default browser/app
      if (!kIsWeb) {
        // Try external application first (opens in browser/phone/email app)
        try {
          final result = await launchUrl(
            uri,
            mode: LaunchMode.externalApplication,
          );
          if (result) {
            debugPrint('URL Launch: Success with externalApplication mode');
            return true;
          }
        } catch (e) {
          debugPrint('URL Launch: externalApplication failed: $e');
        }

        // Fallback to platformDefault
        try {
          final result = await launchUrl(uri, mode: LaunchMode.platformDefault);
          if (result) {
            debugPrint('URL Launch: Success with platformDefault mode');
            return true;
          }
        } catch (e) {
          debugPrint('URL Launch: platformDefault failed: $e');
        }

        // Last resort: inAppWebView for web URLs
        if (uri.scheme == 'https' || uri.scheme == 'http') {
          try {
            final result = await launchUrl(uri, mode: LaunchMode.inAppWebView);
            debugPrint('URL Launch: inAppWebView result: $result');
            return result;
          } catch (e) {
            debugPrint('URL Launch: inAppWebView failed: $e');
          }
        }

        return false;
      }

      // mailto/tel in a new tab leaves a blank Chrome page.
      // Open those in the current tab so the mail/phone handler can take over.
      final openInSameTab = _sameTabSchemes.contains(uri.scheme);
      return await launchUrl(
        uri,
        mode: LaunchMode.platformDefault,
        webOnlyWindowName: openInSameTab ? '_self' : '_blank',
      );
    } catch (e) {
      debugPrint('URL Launch Error: $e');
      return false;
    }
  }

  /// Launch web URL (https/http)
  static Future<bool> launchWebUrl(String url) async {
    return launch(url);
  }

  /// Launch phone call
  static Future<bool> launchPhone(String phoneNumber) async {
    // Remove spaces and ensure proper format
    final cleanNumber = phoneNumber.replaceAll(' ', '').replaceAll('-', '');
    final url = cleanNumber.startsWith('tel:')
        ? cleanNumber
        : 'tel:$cleanNumber';
    debugPrint('Phone Launch: $url');
    return launch(url);
  }

  /// Launch email.
  /// On web, Gmail compose opens in a new tab so visitors can write immediately.
  /// On other platforms, the device mail app opens through mailto.
  static Future<bool> launchEmail(
    String email, {
    String? subject,
    String? body,
  }) async {
    final address = _emailAddress(email);

    if (kIsWeb) {
      final query = <String, String>{
        'view': 'cm',
        'fs': '1',
        'to': address,
        if (subject != null && subject.isNotEmpty) 'su': subject,
        if (body != null && body.isNotEmpty) 'body': body,
      };
      final gmailUrl = Uri.https('mail.google.com', '/mail/', query).toString();
      debugPrint('Email Launch (web): $gmailUrl');
      return launch(gmailUrl);
    }

    String url;
    if (email.startsWith('mailto:')) {
      url = email;
    } else {
      final params = <String>[];
      if (subject != null) {
        params.add('subject=${Uri.encodeComponent(subject)}');
      }
      if (body != null) params.add('body=${Uri.encodeComponent(body)}');
      url = 'mailto:$address${params.isNotEmpty ? '?${params.join('&')}' : ''}';
    }
    debugPrint('Email Launch: $url');
    return launch(url);
  }

  /// Launch GitHub profile - uses full URL to avoid any truncation
  static Future<bool> launchGitHub(String username) async {
    final url = 'https://github.com/$username';
    debugPrint('GitHub Launch: $url');
    return launch(url);
  }

  /// Launch LinkedIn profile from a full URL or username
  static Future<bool> launchLinkedIn(String urlOrUsername) async {
    final value = urlOrUsername.trim();
    final url = value.startsWith('http')
        ? value
        : 'https://www.linkedin.com/in/$value';
    debugPrint('LinkedIn Launch: $url');
    return launch(url);
  }

  /// Open WhatsApp chat for a phone number (works on web + mobile)
  /// [phoneNumber] can include +, spaces, or dashes — cleaned to digits.
  static Future<bool> launchWhatsApp(
    String phoneNumber, {
    String? message,
  }) async {
    final digits = phoneNumber.replaceAll(RegExp(r'[^\d]'), '');
    if (digits.isEmpty) return false;

    final uri = Uri.https(
      'wa.me',
      '/$digits',
      message == null || message.isEmpty ? null : {'text': message},
    );
    debugPrint('WhatsApp Launch: $uri');
    return launch(uri.toString());
  }

  static String _emailAddress(String email) {
    var value = email.trim();
    if (value.startsWith('mailto:')) {
      value = value.substring('mailto:'.length);
    }
    return value.split('?').first;
  }
}
