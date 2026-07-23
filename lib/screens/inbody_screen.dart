import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../providers/inbody_provider.dart';
import '../providers/settings_provider.dart';
import '../models/inbody_log_model.dart';

class InBodyScreen extends ConsumerStatefulWidget {
  const InBodyScreen({super.key});

  @override
  ConsumerState<InBodyScreen> createState() => _InBodyScreenState();
}

class _InBodyScreenState extends ConsumerState<InBodyScreen> {
  @override
  Widget build(BuildContext context) {
    final logsAsync = ref.watch(inBodyLogsProvider);
    final settings = ref.watch(settingsProvider);
    final unit = settings['unit'] as String? ?? 'kg';

    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0A0A0A),
        title: const Text('تتبع الوزن والإنبودي (InBody)', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.sync),
            onPressed: () async {
              final ok = await ref.read(inBodyLogsProvider.notifier).sync();
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(ok ? 'تمت المزامنة بنجاح' : 'حدث خطأ في المزامنة')),
                );
              }
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: Colors.deepPurpleAccent,
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text('تسجيل إنبودي جديد', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        onPressed: () => _showAddDialog(context, unit),
      ),
      body: logsAsync.when(
        data: (logs) {
          if (logs.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.monitor_weight_outlined, size: 64, color: Colors.grey.shade700),
                  const SizedBox(height: 16),
                  Text(
                    'لا يوجد قياسات إنبودي أو وزن مسجلة.',
                    style: TextStyle(color: Colors.grey.shade400, fontSize: 16),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'يمكنك إضافة بياناتك يدويًا أو عبر تحديثات الـ AI مباشرة في Supabase',
                    style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            );
          }

          final latest = logs.first;

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              // Summary Header Card
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF241442), Color(0xFF140D26)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.deepPurpleAccent.withAlpha(100)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('آخر قياس مسجل', style: TextStyle(color: Colors.deepPurple.shade200, fontSize: 13)),
                        Text(
                          DateFormat('dd/MM/yyyy').format(latest.createdAt),
                          style: TextStyle(color: Colors.grey.shade400, fontSize: 12),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        Text(
                          latest.weight.toStringAsFixed(1),
                          style: const TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(width: 6),
                        Text(unit, style: TextStyle(color: Colors.grey.shade400, fontSize: 18)),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _metricMiniCard('عضلات', latest.muscleMass != null ? '${latest.muscleMass} $unit' : '--'),
                        _metricMiniCard('دهون', latest.bodyFatPercentage != null ? '${latest.bodyFatPercentage}%' : '--'),
                        _metricMiniCard('حرق (BMR)', latest.bmr != null ? '${latest.bmr} cal' : '--'),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Text('سجل التغييرات', style: TextStyle(color: Colors.grey.shade300, fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              ...logs.map((log) => _buildInBodyItem(log, unit)),
            ],
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, s) => const Center(child: Text('حدث خطأ في تحميل البيانات', style: TextStyle(color: Colors.white))),
      ),
    );
  }

  Widget _metricMiniCard(String label, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFF0A0A0A).withAlpha(150),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Text(label, style: TextStyle(color: Colors.grey.shade400, fontSize: 11)),
          const SizedBox(height: 4),
          Text(value, style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildInBodyItem(InBodyLog log, String unit) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF141414),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFF262626)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'الوزن: ${log.weight.toStringAsFixed(1)} $unit',
                style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
              ),
              Row(
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: log.synced ? Colors.green : Colors.orange,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    DateFormat('dd/MM/yyyy - HH:mm').format(log.createdAt),
                    style: TextStyle(color: Colors.grey.shade500, fontSize: 11),
                  ),
                ],
              ),
            ],
          ),
          if (log.muscleMass != null || log.bodyFatPercentage != null || log.bmr != null) ...[
            const SizedBox(height: 8),
            Wrap(
              spacing: 12,
              runSpacing: 6,
              children: [
                if (log.muscleMass != null)
                  Text('عضل: ${log.muscleMass} $unit', style: TextStyle(color: Colors.grey.shade400, fontSize: 12)),
                if (log.bodyFatPercentage != null)
                  Text('نسبة الدهون: ${log.bodyFatPercentage}%', style: TextStyle(color: Colors.grey.shade400, fontSize: 12)),
                if (log.bmr != null)
                  Text('BMR: ${log.bmr}', style: TextStyle(color: Colors.grey.shade400, fontSize: 12)),
              ],
            ),
          ],
          if (log.notes != null && log.notes!.isNotEmpty) ...[
            const SizedBox(height: 6),
            Text('ملاحظات: ${log.notes}', style: TextStyle(color: Colors.grey.shade500, fontSize: 12)),
          ],
        ],
      ),
    );
  }

  void _showAddDialog(BuildContext context, String unit) {
    final weightCtrl = TextEditingController();
    final muscleCtrl = TextEditingController();
    final fatPctCtrl = TextEditingController();
    final bmrCtrl = TextEditingController();
    final notesCtrl = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF141414),
        title: const Text('تسجيل قراءة إنبودي / وزن جديد', style: TextStyle(color: Colors.white, fontSize: 16)),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildInput('الوزن ($unit) *', weightCtrl, keyboard: TextInputType.number),
              _buildInput('الكتلة العضلية ($unit)', muscleCtrl, keyboard: TextInputType.number),
              _buildInput('نسبة الدهون (%)', fatPctCtrl, keyboard: TextInputType.number),
              _buildInput('معدل الحرق (BMR)', bmrCtrl, keyboard: TextInputType.number),
              _buildInput('ملاحظات', notesCtrl, maxLines: 2),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('إلغاء', style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.deepPurpleAccent),
            onPressed: () async {
              final w = double.tryParse(weightCtrl.text.trim());
              if (w == null || w <= 0) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('يرجى إدخال وزن صحيح')),
                );
                return;
              }

              final newLog = InBodyLog(
                weight: w,
                muscleMass: double.tryParse(muscleCtrl.text.trim()),
                bodyFatPercentage: double.tryParse(fatPctCtrl.text.trim()),
                bmr: int.tryParse(bmrCtrl.text.trim()),
                notes: notesCtrl.text.trim().isEmpty ? null : notesCtrl.text.trim(),
                createdAt: DateTime.now(),
                synced: false,
              );

              await ref.read(inBodyLogsProvider.notifier).addLog(newLog);
              if (ctx.mounted) Navigator.pop(ctx);
            },
            child: const Text('حفظ', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  Widget _buildInput(String label, TextEditingController ctrl,
      {TextInputType? keyboard, int maxLines = 1}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: TextField(
        controller: ctrl,
        keyboardType: keyboard,
        maxLines: maxLines,
        style: const TextStyle(color: Colors.white, fontSize: 14),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(color: Colors.grey.shade400, fontSize: 12),
          filled: true,
          fillColor: const Color(0xFF0A0A0A),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: Color(0xFF262626))),
        ),
      ),
    );
  }
}
