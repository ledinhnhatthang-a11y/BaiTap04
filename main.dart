import 'package:flutter/material.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ProfilePage(),
    ),
  );
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  static const _bgColor = Color(0xFFF8FAFC);
  static const _textPrimary = Color(0xFF0F172A);
  static const _textSecondary = Color(0xFF64748B);
  static const _borderColor = Color(0xFFE2E8F0);

  static const List<_SkillItem> _skills = [
    _SkillItem(
      label: 'Flutter',
      icon: Icons.flutter_dash,
      bgColor: Color(0xFFE0F2FE),
      fgColor: Color(0xFF0369A1),
    ),
    _SkillItem(
      label: 'Dart',
      icon: Icons.code,
      bgColor: Color(0xFFDCFCE7),
      fgColor: Color(0xFF15803D),
    ),
    _SkillItem(
      label: 'Clean Arch',
      icon: Icons.layers,
      bgColor: Color(0xFFFFE4E6),
      fgColor: Color(0xFFBE123C),
    ),
    _SkillItem(
      label: 'UI/UX',
      icon: Icons.design_services,
      bgColor: Color(0xFFF3E8FF),
      fgColor: Color(0xFF7E22CE),
    ),
    _SkillItem(
      label: 'Firebase',
      icon: Icons.local_fire_department,
      bgColor: Color(0xFFFEF3C7),
      fgColor: Color(0xFFB45309),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgColor,
      body: SingleChildScrollView(
        child: Center(
          child: SizedBox(
            width: 390,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 44, 24, 36),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const _HeaderBar(),
                  const SizedBox(height: 24),
                  const _ProfileHeader(),
                  const SizedBox(height: 24),
                  const _StatsCard(),
                  const SizedBox(height: 24),
                  const Text(
                    'About Me',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      height: 21 / 17,
                      color: _textPrimary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Passionate Lead Mobile Engineer specialized in Flutter, Dart, and building high-performance cross-platform applications. Focused on elegant architecture, intuitive UX, and design systems.',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      height: 21 / 14,
                      color: Color(0xFF475569),
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Skills & Expertise',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      height: 21 / 17,
                      color: _textPrimary,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: _skills
                        .map((skill) => _SkillChip(skill: skill))
                        .toList(),
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Featured Projects',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      height: 21 / 17,
                      color: _textPrimary,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: _ProjectCard(
                          title: 'E-Shop Flutter',
                          subtitle: 'Mobile App • 2026',
                          thumbnail: Image.asset(
                            'images/project_eshop.png',
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _ProjectCard(
                          title: 'Crypto Vault',
                          subtitle: 'Finance • Clean Arch',
                          thumbnail: Image.asset(
                            'images/project.png',
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  const _ContactCard(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _HeaderBar extends StatelessWidget {
  const _HeaderBar();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _HeaderIconButton(icon: Icons.arrow_back_ios_new, onTap: () {}),
          const Text(
            'Profile',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              height: 22 / 18,
              color: ProfilePage._textPrimary,
            ),
          ),
          _HeaderIconButton(icon: Icons.share, onTap: () {}),
        ],
      ),
    );
  }
}

class _HeaderIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _HeaderIconButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: ProfilePage._borderColor),
          ),
          child: Icon(icon, size: 20, color: ProfilePage._textPrimary),
        ),
      ),
    );
  }
}

class _ProfileHeader extends StatelessWidget {
  const _ProfileHeader();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          SizedBox(
            width: 140,
            height: 140,
            child: Stack(
              children: [
                // Vòng ngoài trung tính 140x140
                Container(
                  width: 140,
                  height: 140,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: ProfilePage._borderColor,
                  ),
                ),
                // Ảnh đại diện 128x128 + viền trắng 3px
                Center(
                  child: Container(
                    width: 134,
                    height: 134,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 3),
                    ),
                    child: ClipOval(
                      child: Image.asset(
                        'images/avatar.png',
                        width: 128,
                        height: 128,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                // Huy hiệu xác minh 32x32
                Positioned(
                  right: 6,
                  bottom: 6,
                  child: Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: const Color(0xFF0284C7),
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 3),
                    ),
                    child: const Icon(
                      Icons.check,
                      size: 16,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Alex Rivers',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w700,
              height: 29 / 24,
              color: ProfilePage._textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Lead Mobile Engineer',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w500,
              height: 18 / 15,
              color: ProfilePage._textSecondary,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            height: 30,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xFFF1F5F9),
              border: Border.all(color: ProfilePage._borderColor),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.location_on, size: 14, color: Color(0xFF475569)),
                SizedBox(width: 6),
                Text(
                  'Tokyo, Japan',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    height: 16 / 13,
                    color: Color(0xFF475569),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StatsCard extends StatelessWidget {
  const _StatsCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minHeight: 78),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 17),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFF1F5F9)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0D0F1729),
            blurRadius: 18,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          const Expanded(child: _StatItem(value: '148', label: 'Projects')),
          _verticalDivider(),
          const Expanded(child: _StatItem(value: '9 Yrs', label: 'Experience')),
          _verticalDivider(),
          const Expanded(child: _StatItem(value: '4.9', label: 'Rating')),
        ],
      ),
    );
  }

  Widget _verticalDivider() {
    return Container(width: 1, height: 28, color: ProfilePage._borderColor);
  }
}

class _StatItem extends StatelessWidget {
  final String value;
  final String label;

  const _StatItem({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            height: 24 / 20,
            color: ProfilePage._textPrimary,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            height: 15 / 12,
            color: ProfilePage._textSecondary,
          ),
        ),
      ],
    );
  }
}

class _SkillItem {
  final String label;
  final IconData icon;
  final Color bgColor;
  final Color fgColor;

  const _SkillItem({
    required this.label,
    required this.icon,
    required this.bgColor,
    required this.fgColor,
  });
}

class _SkillChip extends StatelessWidget {
  final _SkillItem skill;

  const _SkillChip({required this.skill});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 32,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: skill.bgColor,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(skill.icon, size: 16, color: skill.fgColor),
          const SizedBox(width: 6),
          Text(
            skill.label,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              height: 16 / 13,
              color: skill.fgColor,
            ),
          ),
        ],
      ),
    );
  }
}

class _ProjectCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final Widget thumbnail;

  const _ProjectCard({
    required this.title,
    required this.subtitle,
    required this.thumbnail,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 145,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: ProfilePage._borderColor),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0A0F1729),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: double.infinity, height: 85, child: thumbnail),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      height: 16 / 13,
                      color: ProfilePage._textPrimary,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      height: 16 / 12,
                      color: ProfilePage._textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ContactCard extends StatelessWidget {
  const _ContactCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: ProfilePage._borderColor),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0A0F1729),
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: const Column(
        children: [
          _ContactRow(
            icon: Icons.alternate_email,
            iconColor: Color(0xFF334155),
            iconBoxColor: Color(0xFFF1F5F9),
            title: 'Contact Information',
            titleColor: ProfilePage._textPrimary,
            isBold: true,
          ),
          Divider(height: 1, thickness: 1, color: Color(0xFFF1F5F9)),
          _ContactRow(
            icon: Icons.email,
            iconColor: Color(0xFF475569),
            iconBoxColor: Color(0xFFF8FAFC),
            title: 'alex.rivers@email.com',
            titleColor: Color(0xFF334155),
          ),
          Divider(height: 1, thickness: 1, color: Color(0xFFF1F5F9)),
          _ContactRow(
            icon: Icons.phone,
            iconColor: Color(0xFF475569),
            iconBoxColor: Color(0xFFF8FAFC),
            title: '+81 (90) 1234-5678',
            titleColor: Color(0xFF334155),
          ),
        ],
      ),
    );
  }
}

class _ContactRow extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final Color iconBoxColor;
  final String title;
  final Color titleColor;
  final bool isBold;

  const _ContactRow({
    required this.icon,
    required this.iconColor,
    required this.iconBoxColor,
    required this.title,
    required this.titleColor,
    this.isBold = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      child: SizedBox(
        height: 62,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: iconBoxColor,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, size: 20, color: iconColor),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: isBold ? FontWeight.w700 : FontWeight.w500,
                    height: 17 / 14,
                    color: titleColor,
                  ),
                ),
              ),
              const Icon(
                Icons.chevron_right,
                size: 20,
                color: ProfilePage._textSecondary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
