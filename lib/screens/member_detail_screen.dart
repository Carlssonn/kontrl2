import 'package:flutter/material.dart';

import '../models/member.dart';
import '../models/members_data.dart';

class MemberDetailScreen extends StatelessWidget {
  final Member member;

   MemberDetailScreen({super.key, required this.member});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: Colors.grey[50],
        appBar: AppBar(
          title: Text(
            '${member.name} (кор. ${member.nameKorean}; яп. ${member.nameJapanese})',
            style: TextStyle(fontSize: 14, color: Colors.black87),
          ),
          backgroundColor: Colors.white,
          elevation: 0,
          iconTheme: IconThemeData(color: Colors.black87),
          bottom: PreferredSize(
            preferredSize: Size.fromHeight(49),
            child: Column(
              children: [
                Container(color: Colors.grey[200], height: 1),
                TabBar(
                  tabs: [
                    Tab(text: 'Подробности'),
                    Tab(text: 'Факты'),
                  ],
                  labelColor: Color(0xFFFF6B6B),
                  unselectedLabelColor: Colors.grey,
                  indicatorColor: Color(0xFFFF6B6B),
                ),
              ],
            ),
          ),
        ),
        body: TabBarView(
          children: [
            _DetailsTab(member: member),
            _FactsTab(member: member),
          ],
        ),
      ),
    );
  }
}

class _DetailsTab extends StatelessWidget {
  final Member member;
  _DetailsTab({required this.member});

  @override
  Widget build(BuildContext context) {
    final otherMembers =
        twiceMembers.where((m) => m.name != member.name).take(3).toList();

    return SingleChildScrollView(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _MemberAvatar(member: member, size: 140),
              SizedBox(width: 12),
              Column(
                children: [
                  _SmallAvatar(member: member),
                  SizedBox(height: 8),
                  _SmallAvatar(member: member),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          _InfoRow(
              label: 'Реальное имя',
              value:
                  '${member.realName}\n${member.realNameChinese}\n${member.realNameKorean}'),
          SizedBox(height: 12),
          _SectionTitle('Другие имена'),
          ...member.otherNames.map((name) => Padding(
                padding: EdgeInsets.symmetric(vertical: 2),
                child: Text(name, style: TextStyle(fontSize: 14)),
              )),
          SizedBox(height: 12),
          _InfoRow(
              label: 'Дата рождения',
              value: '${member.birthDate} (${member.age})'),
          SizedBox(height: 8),
          _InfoRow(label: 'Место рождения', value: member.birthPlace),
          SizedBox(height: 8),
          _InfoRow(label: 'Образование', value: member.education),
          SizedBox(height: 8),
          _InfoRow(label: 'Карьера', value: member.career),
          SizedBox(height: 12),
          _SectionTitle('Характеристика'),
          SizedBox(height: 4),
          Text('Рост', style: TextStyle(fontSize: 13, color: Colors.grey[600])),
          Text('${member.height.toInt()} см', style: TextStyle(fontSize: 14)),
          SizedBox(height: 4),
          Text('Вес', style: TextStyle(fontSize: 13, color: Colors.grey[600])),
          Text('${member.weight.toInt()} кг', style: TextStyle(fontSize: 14)),
          SizedBox(height: 20),
          _SectionTitle('Другие участницы'),
          SizedBox(height: 12),
          Row(
            children: otherMembers
                .map((m) => Padding(
                      padding: EdgeInsets.only(right: 8),
                      child: _OtherMemberCard(
                          member: m,
                          onTap: () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                  builder: (_) =>
                                      MemberDetailScreen(member: m)),
                            );
                          }),
                    ))
                .toList(),
          ),
        ],
      ),
    );
  }
}

class _FactsTab extends StatelessWidget {
  final Member member;
  _FactsTab({required this.member});

  @override
  Widget build(BuildContext context) {
    final otherMembers =
        twiceMembers.where((m) => m.name != member.name).take(3).toList();

    return SingleChildScrollView(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _MemberAvatar(member: member, size: 140),
              SizedBox(width: 12),
              Column(
                children: [
                  _SmallAvatar(member: member),
                  SizedBox(height: 8),
                  _SmallAvatar(member: member),
                ],
              ),
            ],
          ),
          SizedBox(height: 16),
          ...member.facts.map((fact) => Padding(
                padding: EdgeInsets.symmetric(vertical: 6),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('— ',
                        style: TextStyle(
                            fontSize: 14, fontWeight: FontWeight.bold)),
                    Expanded(child: Text(fact, style: TextStyle(fontSize: 14))),
                  ],
                ),
              )),
          SizedBox(height: 20),
          _SectionTitle('Другие участницы'),
          SizedBox(height: 12),
          Row(
            children: otherMembers
                .map((m) => Padding(
                      padding: EdgeInsets.only(right: 8),
                      child: _OtherMemberCard(
                          member: m,
                          onTap: () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                  builder: (_) =>
                                      MemberDetailScreen(member: m)),
                            );
                          }),
                    ))
                .toList(),
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;
  _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
        SizedBox(height: 2),
        Text(value, style: TextStyle(fontSize: 14)),
      ],
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  _SectionTitle(this.title);

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
    );
  }
}

class _MemberAvatar extends StatelessWidget {
  final Member member;
  final double size;
  _MemberAvatar({required this.member, required this.size});

  Color _getColor() {
    final colors = [
      Color(0xFFFF8A80),
      Color(0xFFFF80AB),
      Color(0xFFEA80FC),
      Color(0xFF8C9EFF),
      Color(0xFF80D8FF),
      Color(0xFFA7FFEB),
      Color(0xFFFFFF8D),
      Color(0xFFFFD180),
      Color(0xFFFF9E80),
    ];
    return colors[member.name.codeUnitAt(0) % colors.length];
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: SizedBox(
        width: size,
        height: size,
        child: Image.asset(
          member.imageUrl,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => Container(
            color: _getColor(),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(member.name[0],
                      style: TextStyle(
                          fontSize: 48,
                          fontWeight: FontWeight.bold,
                          color: Colors.white)),
                  Text(member.nameKorean,
                      style: TextStyle(fontSize: 16, color: Colors.white70)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SmallAvatar extends StatelessWidget {
  final Member member;
  const _SmallAvatar({required this.member});

  Color _getColor() {
    final colors = [
      const Color(0xFFFF8A80),
      const Color(0xFFFF80AB),
      const Color(0xFFEA80FC),
      const Color(0xFF8C9EFF),
      const Color(0xFF80D8FF),
      const Color(0xFFA7FFEB),
      const Color(0xFFFFFF8D),
      const Color(0xFFFFD180),
      const Color(0xFFFF9E80),
    ];
    return colors[(member.name.codeUnitAt(0) + 2) % colors.length];
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(6),
      child: SizedBox(
        width: 60,
        height: 60,
        child: Image.asset(
          member.imageUrl,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => Container(
            color: _getColor(),
            child: Center(
              child: Text(member.name[0],
                  style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white)),
            ),
          ),
        ),
      ),
    );
  }
}

class _OtherMemberCard extends StatelessWidget {
  final Member member;
  final VoidCallback onTap;
  const _OtherMemberCard({required this.member, required this.onTap});

  Color _getColor() {
    final colors = [
      const Color(0xFFFF8A80),
      const Color(0xFFFF80AB),
      const Color(0xFFEA80FC),
      const Color(0xFF8C9EFF),
      const Color(0xFF80D8FF),
      const Color(0xFFA7FFEB),
      const Color(0xFFFFFF8D),
      const Color(0xFFFFD180),
      const Color(0xFFFF9E80),
    ];
    return colors[member.name.codeUnitAt(0) % colors.length];
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: SizedBox(
            width: 80,
            height: 80,
            child: Image.asset(
              member.imageUrl,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                color: _getColor(),
                child: Center(
                  child: Text(member.name[0],
                      style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.white)),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text(member.name,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
        Text(member.role,
            style: TextStyle(fontSize: 11, color: Colors.grey[600])),
        const SizedBox(height: 4),
        SizedBox(
          width: 80,
          height: 26,
          child: ElevatedButton(
            onPressed: onTap,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFFF6B6B),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20)),
              padding: EdgeInsets.zero,
            ),
            child: const Text('Подробнее', style: TextStyle(fontSize: 10)),
          ),
        ),
      ],
    );
  }
}
