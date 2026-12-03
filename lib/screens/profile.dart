import 'package:flutter/material.dart';
import '../theme.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const SizedBox(height: 10),
        Center(
          child: Container(
            padding: const EdgeInsets.all(3),
            decoration: const BoxDecoration(
                shape: BoxShape.circle, gradient: gradientMain),
            child: const CircleAvatar(
              radius: 46,
              backgroundColor: AppColors.card,
              child: Icon(Icons.person, size: 50),
            ),
          ),
        ),
        const SizedBox(height: 10),
        const Center(
            child: Text('مستخدم Azal',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800))),
        const Center(
            child: Text('ID: 100245',
                style: TextStyle(color: AppColors.textDim))),
        const SizedBox(height: 18),
        Row(children: [
          _stat('المتابعون', '128'),
          _stat('يتابع', '64'),
          _stat('المستوى', '7'),
        ]),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
              color: AppColors.card, borderRadius: BorderRadius.circular(18)),
          child: Row(children: [
            const Icon(Icons.monetization_on, color: AppColors.gold, size: 32),
            const SizedBox(width: 10),
            const Expanded(
              child: Text('رصيدي: 1500 عملة',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
            ),
            ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white),
                child: const Text('شحن')),
          ]),
        ),
        const SizedBox(height: 12),
        _item(Icons.edit_rounded, 'تعديل الملف الشخصي'),
        _item(Icons.card_giftcard_rounded, 'هداياي'),
        _item(Icons.account_balance_wallet_rounded, 'المحفظة'),
        _item(Icons.business_rounded, 'وكالتي'),
        _item(Icons.settings_rounded, 'الإعدادات'),
        _item(Icons.help_outline_rounded, 'المساعدة'),
      ],
    );
  }

  Widget _stat(String l, String v) => Expanded(
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 4),
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
              color: AppColors.card, borderRadius: BorderRadius.circular(16)),
          child: Column(children: [
            Text(v,
                style:
                    const TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
            Text(l,
                style:
                    const TextStyle(fontSize: 12, color: AppColors.textDim)),
          ]),
        ),
      );

  Widget _item(IconData i, String t) => Container(
        margin: const EdgeInsets.only(top: 8),
        decoration: BoxDecoration(
            color: AppColors.card, borderRadius: BorderRadius.circular(14)),
        child: ListTile(
          leading: Icon(i, color: AppColors.accent),
          title: Text(t),
          trailing: const Icon(Icons.chevron_left_rounded),
          onTap: () {},
        ),
      );
}
