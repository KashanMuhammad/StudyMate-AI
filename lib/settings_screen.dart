import 'package:flutter/material.dart';

import 'app_colors.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {

  bool darkMode = false;
  bool notifications = true;

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        title: const Text("Settings"),
      ),

      body: ListView(

        children: [

          SwitchListTile(
            value: darkMode,
            title: const Text("Dark Mode"),
            secondary: const Icon(Icons.dark_mode),
            onChanged: (value) {
              setState(() {
                darkMode = value;
              });
            },
          ),

          SwitchListTile(
            value: notifications,
            title: const Text("Notifications"),
            secondary: const Icon(Icons.notifications),
            onChanged: (value) {
              setState(() {
                notifications = value;
              });
            },
          ),

          const Divider(),

          const ListTile(
            leading: Icon(Icons.info_outline),
            title: Text("About StudyMate AI"),
            subtitle: Text("Version 1.0.0"),
          ),

          const ListTile(
            leading: Icon(Icons.privacy_tip_outlined),
            title: Text("Privacy Policy"),
          ),

          const ListTile(
            leading: Icon(Icons.description_outlined),
            title: Text("Terms & Conditions"),
          ),
        ],
      ),
    );
  }
}