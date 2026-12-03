import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import '../theme.dart';
import '../models.dart';

class RoomScreen extends StatefulWidget {
  final Room room;
  final bool isHost;
  const RoomScreen({super.key, required this.room, this.isHost = false});
  @override
  State<RoomScreen> createState() => _RoomScreenState();
}

class _RoomScreenState extends State<RoomScreen> {
  final _ctrl = TextEditingController();
  final _scroll = ScrollController();
  final _rnd = Random();
  Timer? _timer;
  bool _micOn = false;
  bool _speakerOn = true;
  int _coins = 1500;
  int? _mySeat;

  late List<Seat> _seats;
  final List<ChatMsg> _msgs = [
    const ChatMsg('النظام', 'مرحباً بكم في غرفة Azal Live 🌙', system: true),
    const ChatMsg('سارة', 'مساء الخير جميعاً'),
    const ChatMsg('علي', 'أهلاً وسهلاً 👋'),
  ];

  @override
  void initState() {
    super.initState();
    _seats = [
      Seat(name: widget.room.host, speaking: true),
      const Seat(name: 'سارة'),
      const Seat(name: 'علي', muted: true),
      const Seat(),
      const Seat(name: 'نور'),
      const Seat(),
      const Seat(),
      const Seat(),
    ];
    _timer = Timer.periodic(const Duration(seconds: 2), (_) {
      if (!mounted) return;
      setState(() {
        _seats = [
          for (final s in _seats)
            Seat(
                name: s.name,
                muted: s.muted,
                speaking: s.name != null && !s.muted && _rnd.nextBool()),
        ];
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _ctrl.dispose();
    _scroll.dispose();
    super.dispose();
  }

  void _send() {
    final t = _ctrl.text.trim();
    if (t.isEmpty) return;
    setState(() => _msgs.add(ChatMsg('أنا', t)));
    _ctrl.clear();
    _scrollDown();
  }

  void _scrollDown() => Future.delayed(const Duration(milliseconds: 100), () {
        if (_scroll.hasClients) {
          _scroll.animateTo(_scroll.position.maxScrollExtent,
              duration: const Duration(milliseconds: 200), curve: Curves.easeOut);
        }
      });

  void _takeSeat(int i) {
    if (_seats[i].name != null) return;
    setState(() {
      if (_mySeat != null) _seats[_mySeat!] = const Seat();
      _seats[i] = const Seat(name: 'أنا');
      _mySeat = i;
      _micOn = true;
      _msgs.add(const ChatMsg('النظام', 'صعدت إلى المايك 🎤', system: true));
    });
    _scrollDown();
  }

  void _openGifts() {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.card,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (_) => Directionality(
        textDirection: TextDirection.rtl,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(children: [
                const Text('الهدايا',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
                const Spacer(),
                const Icon(Icons.monetization_on, color: AppColors.gold),
                const SizedBox(width: 4),
                Text('$_coins'),
              ]),
              const SizedBox(height: 12),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: gifts.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                    childAspectRatio: .85),
                itemBuilder: (_, i) {
                  final g = gifts[i];
                  return InkWell(
                    onTap: () {
                      if (_coins < g.price) return;
                      Navigator.pop(context);
                      setState(() {
                        _coins -= g.price;
                        _msgs.add(ChatMsg(
                            'النظام', 'أرسلت ${g.name} ${g.emoji}',
                            system: true));
                      });
                      _scrollDown();
                    },
                    child: Container(
                      decoration: BoxDecoration(
                          color: AppColors.card2,
                          borderRadius: BorderRadius.circular(14)),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(g.emoji, style: const TextStyle(fontSize: 30)),
                          const SizedBox(height: 4),
                          Text(g.name, style: const TextStyle(fontSize: 12)),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(Icons.monetization_on,
                                  size: 12, color: AppColors.gold),
                              Text(' ${g.price}',
                                  style: const TextStyle(
                                      fontSize: 11, color: AppColors.gold)),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [widget.room.color.withOpacity(.45), AppColors.bg],
            begin: Alignment.topCenter,
            end: Alignment.center,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              _header(),
              const SizedBox(height: 8),
              _seatsGrid(),
              const SizedBox(height: 8),
              Expanded(child: _chat()),
              _bottomBar(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _header() => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        child: Row(
          children: [
            IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.keyboard_arrow_down_rounded, size: 30)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(widget.room.name,
                      style: const TextStyle(
                          fontSize: 17, fontWeight: FontWeight.w800)),
                  Text('ID: ${1000 + int.parse(widget.room.id) * 137}',
                      style: const TextStyle(
                          fontSize: 12, color: AppColors.textDim)),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                  color: Colors.black38, borderRadius: BorderRadius.circular(14)),
              child: Row(children: [
                const Icon(Icons.headphones, size: 15),
                const SizedBox(width: 4),
                Text('${widget.room.listeners}',
                    style: const TextStyle(fontSize: 12)),
              ]),
            ),
            IconButton(onPressed: () {}, icon: const Icon(Icons.more_vert)),
          ],
        ),
      );

  Widget _seatsGrid() => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: _seats.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4, mainAxisSpacing: 8, childAspectRatio: .85),
          itemBuilder: (_, i) {
            final s = _seats[i];
            final empty = s.name == null;
            return GestureDetector(
              onTap: () => _takeSeat(i),
              child: Column(
                children: [
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        width: 62,
                        height: 62,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                              color: s.speaking
                                  ? AppColors.green
                                  : Colors.transparent,
                              width: 3),
                          color: empty ? AppColors.card : AppColors.card2,
                        ),
                        child: empty
                            ? const Icon(Icons.chair_alt_rounded,
                                color: AppColors.textDim)
                            : Center(
                                child: Text(s.name!.characters.first,
                                    style: const TextStyle(
                                        fontSize: 24,
                                        fontWeight: FontWeight.w800))),
                      ),
                      if (!empty && s.muted)
                        const Positioned(
                          bottom: 0,
                          right: 0,
                          child: CircleAvatar(
                              radius: 10,
                              backgroundColor: Colors.red,
                              child: Icon(Icons.mic_off, size: 12)),
                        ),
                      if (i == 0)
                        const Positioned(
                            top: -2,
                            child: Text('👑', style: TextStyle(fontSize: 16))),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(empty ? '${i + 1}' : s.name!,
                      style: const TextStyle(
                          fontSize: 11, color: AppColors.textDim)),
                ],
              ),
            );
          },
        ),
      );

  Widget _chat() => Container(
        margin: const EdgeInsets.symmetric(horizontal: 12),
        child: ListView.builder(
          controller: _scroll,
          itemCount: _msgs.length,
          itemBuilder: (_, i) {
            final m = _msgs[i];
            return Align(
              alignment: Alignment.centerRight,
              child: Container(
                margin: const EdgeInsets.symmetric(vertical: 3),
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                decoration: BoxDecoration(
                  color: m.system
                      ? AppColors.primary.withOpacity(.25)
                      : Colors.black38,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: RichText(
                  text: TextSpan(children: [
                    TextSpan(
                        text: '${m.user}: ',
                        style: TextStyle(
                            color: m.system ? AppColors.gold : AppColors.accent,
                            fontWeight: FontWeight.w700)),
                    TextSpan(
                        text: m.text,
                        style: const TextStyle(color: Colors.white)),
                  ]),
                ),
              ),
            );
          },
        ),
      );

  Widget _bottomBar() => Container(
        padding: const EdgeInsets.fromLTRB(12, 8, 12, 10),
        color: AppColors.card,
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: _ctrl,
                onSubmitted: (_) => _send(),
                decoration: InputDecoration(
                  hintText: 'اكتب رسالة...',
                  isDense: true,
                  filled: true,
                  fillColor: AppColors.bg,
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(22),
                      borderSide: BorderSide.none),
                  suffixIcon: IconButton(
                      onPressed: _send,
                      icon: const Icon(Icons.send_rounded,
                          color: AppColors.accent)),
                ),
              ),
            ),
            const SizedBox(width: 6),
            _circle(Icons.card_giftcard_rounded, AppColors.accent, _openGifts),
            _circle(_micOn ? Icons.mic : Icons.mic_off,
                _micOn ? AppColors.green : AppColors.textDim, () {
              if (_mySeat == null) return;
              setState(() => _micOn = !_micOn);
            }),
            _circle(_speakerOn ? Icons.volume_up : Icons.volume_off,
                AppColors.primary, () => setState(() => _speakerOn = !_speakerOn)),
          ],
        ),
      );

  Widget _circle(IconData i, Color c, VoidCallback t) => IconButton(
        onPressed: t,
        icon: Icon(i, color: c),
        style: IconButton.styleFrom(backgroundColor: AppColors.bg),
      );
}
