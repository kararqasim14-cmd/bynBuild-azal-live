import 'package:flutter/material.dart';
import '../theme.dart';
import '../models.dart';
import 'room.dart';
import 'agency.dart';
import 'profile.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      const _RoomsPage(),
      const AgencyScreen(),
      const ProfileScreen(),
    ];
    return Scaffold(
      body: SafeArea(child: pages[_tab]),
      floatingActionButton: _tab == 0
          ? FloatingActionButton.extended(
              backgroundColor: AppColors.primary,
              onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => RoomScreen(room: rooms.first, isHost: true))),
              icon: const Icon(Icons.mic),
              label: const Text('ابدأ غرفتك'),
            )
          : null,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _tab,
        onTap: (i) => setState(() => _tab = i),
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.home_rounded), label: 'الغرف'),
          BottomNavigationBarItem(
              icon: Icon(Icons.business_rounded), label: 'الوكالات'),
          BottomNavigationBarItem(
              icon: Icon(Icons.person_rounded), label: 'حسابي'),
        ],
      ),
    );
  }
}

class _RoomsPage extends StatefulWidget {
  const _RoomsPage();
  @override
  State<_RoomsPage> createState() => _RoomsPageState();
}

class _RoomsPageState extends State<_RoomsPage> {
  String _filter = 'الكل';
  final _tags = ['الكل', 'ترفيه', 'غناء', 'شعر', 'دردشة', 'ألعاب'];

  @override
  Widget build(BuildContext context) {
    final list =
        rooms.where((r) => _filter == 'الكل' || r.tag == _filter).toList();
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
          child: Row(
            children: [
              ShaderMask(
                shaderCallback: (r) => gradientMain.createShader(r),
                child: const Text('Azal Live',
                    style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                        color: Colors.white)),
              ),
              const Spacer(),
              IconButton(
                  onPressed: () {}, icon: const Icon(Icons.search_rounded)),
              IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.notifications_none_rounded)),
            ],
          ),
        ),
        // banner
        Container(
          height: 110,
          margin: const EdgeInsets.symmetric(horizontal: 16),
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
              gradient: gradientMain, borderRadius: BorderRadius.circular(20)),
          child: Row(
            children: [
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('مسابقة الأسبوع 🏆',
                        style: TextStyle(
                            fontSize: 20, fontWeight: FontWeight.w800)),
                    SizedBox(height: 4),
                    Text('أرسل الهدايا وتصدّر قائمة الداعمين',
                        style: TextStyle(color: Colors.white70)),
                  ],
                ),
              ),
              const Text('🎁', style: TextStyle(fontSize: 48)),
            ],
          ),
        ),
        SizedBox(
          height: 52,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            scrollDirection: Axis.horizontal,
            itemCount: _tags.length,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (_, i) {
              final sel = _tags[i] == _filter;
              return ChoiceChip(
                label: Text(_tags[i]),
                selected: sel,
                onSelected: (_) => setState(() => _filter = _tags[i]),
                selectedColor: AppColors.primary,
                backgroundColor: AppColors.card,
                side: BorderSide.none,
              );
            },
          ),
        ),
        Expanded(
          child: GridView.builder(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 90),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: .95,
            ),
            itemCount: list.length,
            itemBuilder: (_, i) => _RoomCard(room: list[i]),
          ),
        ),
      ],
    );
  }
}

class _RoomCard extends StatelessWidget {
  final Room room;
  const _RoomCard({required this.room});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: () => Navigator.push(context,
          MaterialPageRoute(builder: (_) => RoomScreen(room: room))),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          gradient: LinearGradient(
            colors: [room.color.withOpacity(.85), AppColors.card],
            begin: Alignment.topRight,
            end: Alignment.bottomLeft,
          ),
        ),
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                      color: Colors.black38,
                      borderRadius: BorderRadius.circular(10)),
                  child: Row(children: const [
                    Icon(Icons.circle, size: 8, color: AppColors.green),
                    SizedBox(width: 4),
                    Text('مباشر', style: TextStyle(fontSize: 11)),
                  ]),
                ),
                const Spacer(),
                Text(room.country, style: const TextStyle(fontSize: 20)),
              ],
            ),
            const Spacer(),
            CircleAvatar(
              radius: 26,
              backgroundColor: Colors.white24,
              child: Text(room.host.characters.first,
                  style: const TextStyle(
                      fontSize: 22, fontWeight: FontWeight.w800)),
            ),
            const SizedBox(height: 8),
            Text(room.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontWeight: FontWeight.w700)),
            const SizedBox(height: 2),
            Row(
              children: [
                Expanded(
                  child: Text(room.host,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                          fontSize: 12, color: Colors.white70)),
                ),
                const Icon(Icons.headphones, size: 14, color: Colors.white70),
                const SizedBox(width: 3),
                Text('${room.listeners}',
                    style:
                        const TextStyle(fontSize: 12, color: Colors.white70)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
