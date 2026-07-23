import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/settings_provider.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider);
    final unit = settings['unit'] as String? ?? 'kg';

    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0A0A0A),
        title: const Text('الإعدادات', style: TextStyle(fontSize: 18)),
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildSection('وحدات الوزن'),
          _buildTile(
            title: 'الوحدة',
            subtitle: unit == 'kg' ? 'كيلوجرام' : 'باوند',
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                ChoiceChip(
                  label: const Text('kg'),
                  selected: unit == 'kg',
                  selectedColor: Colors.deepPurpleAccent,
                  onSelected: (_) => ref.read(settingsProvider.notifier).setUnit('kg'),
                  labelStyle: TextStyle(
                    color: unit == 'kg' ? Colors.white : Colors.grey.shade400,
                  ),
                ),
                const SizedBox(width: 8),
                ChoiceChip(
                  label: const Text('lb'),
                  selected: unit == 'lb',
                  selectedColor: Colors.deepPurpleAccent,
                  onSelected: (_) => ref.read(settingsProvider.notifier).setUnit('lb'),
                  labelStyle: TextStyle(
                    color: unit == 'lb' ? Colors.white : Colors.grey.shade400,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          _buildSection('عن التطبيق'),
          _buildTile(
            title: 'إصدار',
            subtitle: '2.0.0',
            trailing: const Icon(Icons.info_outline, color: Colors.grey, size: 20),
          ),
          _buildTile(
            title: 'المودل المستخدم',
            subtitle: 'Kimi K2.6',
            trailing: const Icon(Icons.psychology, color: Colors.deepPurpleAccent, size: 20),
          ),
        ],
      ),
    );
  }

  Widget _buildSection(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8, left: 4),
      child: Text(
        title,
        style: TextStyle(
          color: Colors.grey.shade500,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildTile({
    required String title,
    required String subtitle,
    required Widget trailing,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: const Color(0xFF141414),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFF262626)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(color: Colors.white, fontSize: 15)),
                const SizedBox(height: 2),
                Text(subtitle, style: TextStyle(color: Colors.grey.shade500, fontSize: 13)),
              ],
            ),
          ),
          trailing,
        ],
      ),
    );
  }
}
