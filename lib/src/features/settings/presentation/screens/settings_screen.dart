import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/settings_provider.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Settings",
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const SizedBox(height: 10),
          Text(
            "Appearance",
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 10),
          _buildThemeSelector(context, ref, settings),
          const SizedBox(height: 30),

          Text(
            "Temperature Units",
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 10),
          _buildUnitSelector(context, ref, settings),

          const SizedBox(height: 50),
        ],
      ),
    );
  }



  Widget _buildThemeSelector(
      BuildContext context,
      WidgetRef ref,
      SettingsState settings,
      ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: _boxStyle(context),
      child: Column(
        children: [
          _themeTile(context, ref, settings, "System", "system"),
          _themeTile(context, ref, settings, "Light", "light"),
          _themeTile(context, ref, settings, "Dark", "dark"),
        ],
      ),
    );
  }

  Widget _themeTile(
      BuildContext context,
      WidgetRef ref,
      SettingsState settings,
      String label,
      String value,
      ) {
    final isSelected = settings.themeMode == value;

    return ListTile(
      title: Text(label),
      trailing: isSelected
          ? const Icon(CupertinoIcons.check_mark_circled_solid,
          color: Colors.blue)
          : const Icon(CupertinoIcons.circle),
      onTap: () => ref.read(settingsProvider.notifier).setTheme(value),
    );
  }



  Widget _buildUnitSelector(
      BuildContext context,
      WidgetRef ref,
      SettingsState settings,
      ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: _boxStyle(context),
      child: Column(
        children: [
          _unitTile(context, ref, settings, "Celsius (°C)", "metric"),
          _unitTile(context, ref, settings, "Fahrenheit (°F)", "imperial"),
        ],
      ),
    );
  }

  Widget _unitTile(
      BuildContext context,
      WidgetRef ref,
      SettingsState settings,
      String label,
      String unitValue,
      ) {
    final isSelected = settings.unit == unitValue;

    return ListTile(
      title: Text(label),
      trailing: isSelected
          ? const Icon(CupertinoIcons.check_mark_circled_solid,
          color: Colors.red)
          : const Icon(CupertinoIcons.circle),
      onTap: () => ref.read(settingsProvider.notifier).setUnit(unitValue),
    );
  }



  BoxDecoration _boxStyle(BuildContext context) {
    return BoxDecoration(
      borderRadius: BorderRadius.circular(16),
      color: Theme.of(context).cardColor,
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.06),
          blurRadius: 10,
          offset: const Offset(0, 4),
        ),
      ],
    );
  }
}

