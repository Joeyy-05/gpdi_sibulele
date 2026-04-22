import 'package:flutter/material.dart';

import '../../core/navigation/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../home/presentation/widgets/home_bottom_navigation.dart';
import '../home/presentation/widgets/home_drawer.dart';
import '../home/presentation/widgets/home_header.dart';

class ProfilGerejaScreen extends StatelessWidget {
  const ProfilGerejaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const HomeDrawer(currentRoute: AppRoutes.profilGereja),
      bottomNavigationBar: const HomeBottomNavigation(selectedIndex: -1),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              HomeHeader(title: 'Profil Gereja'),
              SizedBox(height: 18),
              _ChurchHeroCard(),
              SizedBox(height: 14),
              _SectionTitle('Awal Mula'),
              SizedBox(height: 8),
              _InfoCard(
                text:
                    'Berdiri sebagai manifestasi misi di tengah masyarakat, GPdI Jemaat Sibulele hadir untuk menjadi rumah pertumbuhan iman bagi keluarga dan generasi muda.',
              ),
              SizedBox(height: 12),
              _SectionTitle('Pertumbuhan'),
              SizedBox(height: 8),
              _InfoCard(
                text:
                    'Dari persekutuan sederhana hingga komunitas yang bertumbuh, gereja ini terus melayani melalui ibadah, pemuridan, dan pelayanan sosial.',
              ),
              SizedBox(height: 18),
              _Subtitle('Visi & Misi'),
              SizedBox(height: 10),
              _VisionCard(),
              SizedBox(height: 12),
              _MissionItem(
                icon: Icons.menu_book_rounded,
                title: 'Pemberdayaan Kaum',
                description:
                    'Membina jemaat melalui pengajaran yang relevan dan kuat secara rohani.',
              ),
              SizedBox(height: 10),
              _MissionItem(
                icon: Icons.groups_rounded,
                title: 'Persekutuan Kasih',
                description:
                    'Membangun komunitas gereja yang erat, saling menopang, dan melayani.',
              ),
              SizedBox(height: 10),
              _MissionItem(
                icon: Icons.public_rounded,
                title: 'Kesaksian Publik',
                description:
                    'Menghadirkan terang Kristus melalui dampak sosial dan pelayanan keluar.',
              ),
              SizedBox(height: 18),
              _Subtitle('Pengakuan Iman'),
              SizedBox(height: 10),
              _FaithList(),
              SizedBox(height: 18),
              _Subtitle('Struktur Pelayanan'),
              SizedBox(height: 12),
              _LeadershipCard(),
              SizedBox(height: 10),
              _StructureRow(),
              SizedBox(height: 18),
              _ServiceStatsCard(),
            ],
          ),
        ),
      ),
    );
  }
}

class _ChurchHeroCard extends StatelessWidget {
  const _ChurchHeroCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: const LinearGradient(
          colors: [Color(0xFF1D2386), Color(0xFF2991D6)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 170,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              gradient: const LinearGradient(
                colors: [Color(0xFF63A8F4), Color(0xFF1A5DB9)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            child: Stack(
              fit: StackFit.expand,
              children: [
                const Positioned(
                  top: 16,
                  left: 0,
                  right: 0,
                  child: Icon(Icons.add_rounded, color: Colors.white, size: 22),
                ),
                Align(
                  alignment: Alignment.bottomCenter,
                  child: CustomPaint(
                    size: const Size(180, 130),
                    painter: _ChurchPainter(),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'GPdI Jemaat Sibulele',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}

class _ChurchPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final roofPaint = Paint()..color = Colors.white;
    final wallPaint = Paint()..color = const Color(0xFFF4F7FF);
    final linePaint = Paint()
      ..color = const Color(0xFFB8D5FF)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    final roof = Path()
      ..moveTo(size.width * 0.08, size.height * 0.62)
      ..lineTo(size.width * 0.5, size.height * 0.06)
      ..lineTo(size.width * 0.92, size.height * 0.62)
      ..close();
    canvas.drawPath(roof, roofPaint);

    final body = RRect.fromRectAndRadius(
      Rect.fromLTWH(
        size.width * 0.22,
        size.height * 0.42,
        size.width * 0.56,
        size.height * 0.52,
      ),
      const Radius.circular(18),
    );
    canvas.drawRRect(body, wallPaint);

    canvas.drawLine(
      Offset(size.width * 0.5, size.height * 0.2),
      Offset(size.width * 0.5, size.height * 0.75),
      linePaint,
    );
    canvas.drawLine(
      Offset(size.width * 0.32, size.height * 0.57),
      Offset(size.width * 0.68, size.height * 0.57),
      linePaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        color: AppColors.primaryBlue,
        fontSize: 15,
        fontWeight: FontWeight.w800,
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  const _InfoCard({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: AppColors.mutedText,
          fontSize: 12,
          height: 1.6,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

class _Subtitle extends StatelessWidget {
  const _Subtitle(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        color: AppColors.primaryBlue,
        fontSize: 22,
        fontWeight: FontWeight.w800,
      ),
    );
  }
}

class _VisionCard extends StatelessWidget {
  const _VisionCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.primaryBlue,
        borderRadius: BorderRadius.circular(18),
      ),
      child: const Text(
        'Menjadi jemaat yang berakar kuat dalam Firman, bertumbuh dalam kasih, dan berdampak bagi Kerajaan Allah.',
        style: TextStyle(
          color: Colors.white,
          fontSize: 14,
          height: 1.55,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _MissionItem extends StatelessWidget {
  const _MissionItem({
    required this.icon,
    required this.title,
    required this.description,
  });

  final IconData icon;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: const Color(0xFFF4F2FF),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: AppColors.accentGold, size: 19),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: AppColors.primaryBlue,
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: const TextStyle(
                    color: AppColors.mutedText,
                    fontSize: 11,
                    height: 1.5,
                    fontWeight: FontWeight.w500,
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

class _FaithList extends StatelessWidget {
  const _FaithList();

  @override
  Widget build(BuildContext context) {
    const items = [
      'Alkitab adalah sumber iman yang benar.',
      'Allah yang Esa, hadir dalam tiga pribadi.',
      'Keselamatan oleh kasih karunia melalui iman kepada Kristus.',
      'Kehidupan Roh Kudus dan kuasa pelayanan-Nya.',
    ];

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: List.generate(
          items.length,
          (index) => Padding(
            padding: EdgeInsets.only(
              bottom: index == items.length - 1 ? 0 : 12,
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${index + 1}'.padLeft(2, '0'),
                  style: const TextStyle(
                    color: AppColors.accentGold,
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    items[index],
                    style: const TextStyle(
                      color: AppColors.mutedText,
                      fontSize: 12,
                      height: 1.5,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _LeadershipCard extends StatelessWidget {
  const _LeadershipCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        color: AppColors.primaryBlue,
        borderRadius: BorderRadius.circular(18),
      ),
      child: const Center(
        child: Text(
          'Gembala / Pendeta',
          style: TextStyle(
            color: Colors.white,
            fontSize: 15,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
    );
  }
}

class _StructureRow extends StatelessWidget {
  const _StructureRow();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: const Column(
        children: [
          Text(
            'Majelis Jemaat',
            style: TextStyle(
              color: AppColors.primaryBlue,
              fontSize: 14,
              fontWeight: FontWeight.w800,
            ),
          ),
          SizedBox(height: 4),
          Text(
            'Wakil Majelis Jemaat',
            style: TextStyle(
              color: AppColors.mutedText,
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _ServiceStatsCard extends StatelessWidget {
  const _ServiceStatsCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _StatItem(label: 'Komisi', value: '05'),
          _StatItem(label: 'Asrama', value: '12'),
          _StatItem(label: 'Pelayanan', value: '30+'),
        ],
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  const _StatItem({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            color: AppColors.primaryBlue,
            fontSize: 18,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(
            color: AppColors.mutedText,
            fontSize: 11,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
