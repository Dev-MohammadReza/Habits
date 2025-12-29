import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:habits/abutmy/abut.my.dart';
import 'package:hive_flutter/hive_flutter.dart';

class SettingsScreen extends StatefulWidget {
  final Function(bool) onThemeChanged;
  const SettingsScreen({super.key, required this.onThemeChanged});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool isDarkTheme = Hive.box('settings').get('isDarkTheme', defaultValue: false);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:  Text(
          "title.appbar.settings".tr(),
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: ListView(
        children: [
          ListTile(
            leading: const Icon(Icons.language),
            title:  Text("title.settings.2".tr()),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () {
              _showLanguageDialog(context);
            },
          ),
          const Divider(thickness: 1, color: Colors.grey),

          SwitchListTile(
            secondary: const Icon(Icons.brightness_6),
            title:  Text("title.settings.3".tr()),
            value: isDarkTheme,
            onChanged: (value) {
              setState(() {
                isDarkTheme = value;
                Hive.box('settings').put('isDarkTheme', value);
              });
              widget.onThemeChanged(value);
            },
          ),
          const Divider(thickness: 1, color: Colors.grey),

          ListTile(
            leading: const Icon(Icons.info_outline),
            title:  Text("title.appbar.abutmy".tr()),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => AbutMyScreen()),
              );
            },
          ),
          const Divider(thickness: 1, color: Colors.grey),
        ],
      ),
    );
  }

  void _showLanguageDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title:  Text("title.settings.2".tr()),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                title:  Text("title.settings.4".tr()),
                onTap: () {
                  context.setLocale(const Locale('fa'));
                  Hive.box('settings').put('language', 'fa');
                  Navigator.pop(context);
                },
              ),
              ListTile(
                title:  Text("title.settings.5".tr()),
                onTap: () {
                  context.setLocale(const Locale('en'));
                  Hive.box('settings').put('language', 'en');
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
