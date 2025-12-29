import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:habits/main.dart';
import 'package:hive/hive.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  Future<void> _selectLanguage(BuildContext context, String lang) async {
    final settings = Hive.box('settings');
    await settings.put('language', lang);
    await context.setLocale(Locale(lang));

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => MainScreen(
          onThemeChanged: (bool value) {
            Hive.box('settings').put('isDarkTheme', value);
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.only(top: 100),
            child: Text(
              "به برنامه خودتان خوش آمدید 👋",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Welcome to your program',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 250),
          const Text(
            'لطفا زبان مورد نیاز خود را انتخاب کنید',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 10),
          const Text(
            'Please select your preferred language',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.only(left: 85),
            child: Row(
              children: [
                ElevatedButton(
                  onPressed: () => _selectLanguage(context, "fa"),
                  child: const Text("🇮🇷 فارسی"),
                ),
                const SizedBox(width: 20),
                ElevatedButton(
                  onPressed: () => _selectLanguage(context, "en"),
                  child: const Text("🇬🇧 English"),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}