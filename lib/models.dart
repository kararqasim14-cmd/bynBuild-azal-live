import 'package:flutter/material.dart';

class Room {
  final String id, name, host, country, tag;
  final int listeners;
  final Color color;
  const Room(this.id, this.name, this.host, this.country, this.tag,
      this.listeners, this.color);
}

class Seat {
  final String? name;
  final bool muted, speaking;
  const Seat({this.name, this.muted = false, this.speaking = false});
}

class ChatMsg {
  final String user, text;
  final bool system;
  const ChatMsg(this.user, this.text, {this.system = false});
}

class Gift {
  final String name, emoji;
  final int price;
  const Gift(this.name, this.emoji, this.price);
}

class Agency {
  final String name;
  final int hosts, level;
  final double income;
  const Agency(this.name, this.hosts, this.level, this.income);
}

const rooms = <Room>[
  Room('1', 'سهرة الأصدقاء 🌙', 'أبو سلمان', '🇸🇦', 'ترفيه', 1243, Color(0xFF8B5CF6)),
  Room('2', 'ليالي بغداد', 'زهراء', '🇮🇶', 'غناء', 987, Color(0xFFEC4899)),
  Room('3', 'ملتقى الشعراء', 'ريم الخالدي', '🇰🇼', 'شعر', 654, Color(0xFF06B6D4)),
  Room('4', 'دردشة مفتوحة', 'كرار', '🇮🇶', 'دردشة', 512, Color(0xFFF59E0B)),
  Room('5', 'ألعاب وضحك 🎮', 'حمودي', '🇪🇬', 'ألعاب', 430, Color(0xFF10B981)),
  Room('6', 'مجلس الطرب', 'أم ياسين', '🇱🇧', 'غناء', 389, Color(0xFFEF4444)),
];

const gifts = <Gift>[
  Gift('وردة', '🌹', 10),
  Gift('قلب', '💖', 50),
  Gift('تاج', '👑', 200),
  Gift('سيارة', '🏎️', 500),
  Gift('صاروخ', '🚀', 1000),
  Gift('أسد', '🦁', 2000),
  Gift('قصر', '🏰', 5000),
  Gift('كون', '🌌', 10000),
];

const agencies = <Agency>[
  Agency('وكالة النجوم', 48, 5, 125000),
  Agency('وكالة الأمل', 31, 4, 84000),
  Agency('وكالة بغداد', 22, 3, 51000),
  Agency('وكالة الريادة', 15, 2, 27500),
];
