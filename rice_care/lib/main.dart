import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'theme/app_theme.dart';
import 'screens/login_page.dart';

const _supabaseUrl = String.fromEnvironment('SUPABASE_URL');
const _supabasePublishableKey = String.fromEnvironment(
  'SUPABASE_PUBLISHABLE_KEY',
);

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final supabaseUrl = _supabaseUrl.trim().replaceAll(RegExp(r'/+$'), '');
  final supabasePublishableKey = _supabasePublishableKey.trim();
  String? configurationError;

  if (supabaseUrl.isEmpty || supabasePublishableKey.isEmpty) {
    configurationError =
        'Supabase is not configured. Provide SUPABASE_URL and '
        'SUPABASE_PUBLISHABLE_KEY using --dart-define.';
  } else {
    final uri = Uri.tryParse(supabaseUrl);
    if (uri == null ||
        (uri.scheme != 'https' && uri.scheme != 'http') ||
        uri.host.isEmpty) {
      configurationError =
          'SUPABASE_URL is invalid. Expected a URL such as '
          'https://YOUR_PROJECT_REF.supabase.co.';
    } else if (supabasePublishableKey.startsWith('sb_secret_')) {
      configurationError =
          'Invalid client key: do not use a Supabase secret key in Flutter. '
          'Use the Publishable key (sb_publishable_...) or legacy anon key.';
    } else if (supabasePublishableKey.toUpperCase().startsWith('YOUR_')) {
      configurationError =
          'SUPABASE_PUBLISHABLE_KEY is still set to a placeholder value. '
          'Copy your real Publishable key from Supabase Dashboard → Project '
          'Settings → API Keys and pass it via --dart-define.';
    }
  }

  if (configurationError == null) {
    try {
      await Supabase.initialize(
        url: supabaseUrl,
        publishableKey: supabasePublishableKey,
      );
    } catch (error) {
      configurationError = 'Failed to initialize Supabase: $error';
    }
  }

  runApp(RiceCareApp(configurationError: configurationError));
}

class RiceCareApp extends StatelessWidget {
  final String? configurationError;

  const RiceCareApp({
    super.key,
    this.configurationError,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'RiceCare',
      theme: AppTheme.theme,
      home: configurationError == null
          ? const LoginPage()
          : _ConfigurationErrorPage(message: configurationError!),
    );
  }
}

class _ConfigurationErrorPage extends StatelessWidget {
  final String message;

  const _ConfigurationErrorPage({required this.message});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(25),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.settings_outlined,
                  size: 72,
                  color: AppTheme.primaryGreen,
                ),
                const SizedBox(height: 16),
                const Text(
                  'Configuration Required',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.darkGreen,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  message,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 15),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
