import 'package:flutter/material.dart';
import '../theme.dart';
import '../models.dart';

class AgencyScreen extends StatelessWidget {
  const AgencyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('الوكالات',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800)),
        const SizedBox(height: 4),
        const Text('انضم لوكالة وابدأ بالربح كمضيف',
            style: TextStyle(color: AppColors.textDim)),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
              gradient: gradientMain, borderRadius: BorderRadius.circular(20)),
          child: Row(children: [
            const Expanded(
              child: Text('أنشئ وكالتك الخاصة وأدر المضيفين',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
            ),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white, foregroundColor: Colors.black),
              child: const Text('إنشاء'),
            ),
          ]),
        ),
        const SizedBox(height: 18),
        const Text('أفضل الوكالات',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
        const SizedBox(height: 10),
        for (var i = 0; i < agencies.length; i++) _tile(i, agencies[i]),
      ],
    );
  }

  Widget _tile(int i, Agency a) => Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
            color: AppColors.card, borderRadius: BorderRadius.circular(16)),
        child: Row(children: [
          CircleAvatar(
            backgroundColor: i == 0 ? AppColors.gold : AppColors.card2,
            foregroundColor: i == 0 ? Colors.black : Colors.white,
            child: Text('${i + 1}',
                style: const TextStyle(fontWeight: FontWeight.w800)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(a.name,
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.w700)),
                const SizedBox(height: 3),
                Text('${a.hosts} مضيف • مستوى ${a.level}',
                    style: const TextStyle(
                        fontSize: 12, color: AppColors.textDim)),
              ],
            ),
          ),
          Column(children: [
            Row(children: [
              const Icon(Icons.monetization_on,
                  size: 16, color: AppColors.gold),
              const SizedBox(width: 3),
              Text(a.income.toStringAsFixed(0),
                  style: const TextStyle(
                      color: AppColors.gold, fontWeight: FontWeight.w700)),
            ]),
            const SizedBox(height: 6),
            OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                  visualDensity: VisualDensity.compact,
                  side: const BorderSide(color: AppColors.primary)),
              child: const Text('انضمام', style: TextStyle(fontSize: 12)),
            ),
          ]),
        ]),
      );
}
