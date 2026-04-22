import 'package:flutter/material.dart';

import '../../core/navigation/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../home/presentation/widgets/home_bottom_navigation.dart';
import '../home/presentation/widgets/home_drawer.dart';
import '../home/presentation/widgets/home_header.dart';

class PelayananScreen extends StatelessWidget {
  const PelayananScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const HomeDrawer(currentRoute: AppRoutes.pelayanan),
      bottomNavigationBar: const HomeBottomNavigation(selectedIndex: -1),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              HomeHeader(title: 'Pelayanan Gereja'),
              SizedBox(height: 18),
              _PelayananHero(),
              SizedBox(height: 16),
              _MinistryCard(
                title: 'Sekolah Minggu',
                description:
                    'Membentuk karakter anak dari usia dini melalui cerita Alkitab, lagu rohani, dan kebersamaan.',
                colors: [Color(0xFFE9D6B0), Color(0xFFA48A66)],
                icon: Icons.menu_book_outlined,
              ),
              SizedBox(height: 12),
              _MinistryCard(
                title: 'Pemuda dan Remaja',
                description:
                    'Wadah yang generatif untuk bertumbuh, belajar memimpin, dan mengenal panggilan dalam iman.',
                colors: [Color(0xFF6EB1A5), Color(0xFF2B6C66)],
                icon: Icons.groups_rounded,
              ),
              SizedBox(height: 12),
              _MinistryCard(
                title: 'Pelayanan Wanita',
                description:
                    'Membangun iman dan persekutuan dalam keluarga melalui doa, kasih, dan pelayanan.',
                colors: [Color(0xFFF4F1F9), Color(0xFFD8D0EA)],
                icon: Icons.woman_2_outlined,
              ),
              SizedBox(height: 12),
              _MinistryCard(
                title: 'Pelayanan Pria',
                description:
                    'Menguatkan kepemimpinan spiritual pria sebagai teladan kasih dan pelayanan.',
                colors: [Color(0xFFF7F4FF), Color(0xFFD9D0F7)],
                icon: Icons.man_2_outlined,
              ),
              SizedBox(height: 12),
              _MinistryCard(
                title: 'Musik dan Pujian',
                description:
                    'Melayani melalui talenta musik dan vokal untuk menciptakan suasana ibadah yang penuh sukacita.',
                colors: [Color(0xFF403128), Color(0xFF0F0F13)],
                icon: Icons.music_note_rounded,
                dark: true,
              ),
              SizedBox(height: 12),
              _MinistryCard(
                title: 'Multimedia',
                description:
                    'Mengelola tata cahaya, visual, dan siaran agar pelayanan gereja tersampaikan dengan jelas.',
                colors: [Color(0xFF173D58), Color(0xFF071B29)],
                icon: Icons.video_settings_outlined,
                dark: true,
              ),
              SizedBox(height: 16),
              _JoinServiceCard(),
            ],
          ),
        ),
      ),
    );
  }
}

class _PelayananHero extends StatelessWidget {
  const _PelayananHero();

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          'Temukan Panggilan Anda',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: AppColors.primaryBlue,
            fontSize: 28,
            height: 1.1,
            fontWeight: FontWeight.w900,
          ),
        ),
        SizedBox(height: 8),
        Text(
          'Bergabung bersama jemaat untuk melayani Tuhan dengan talenta yang diberikan di GPdI.',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: AppColors.mutedText,
            fontSize: 12,
            height: 1.5,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

class _MinistryCard extends StatelessWidget {
  const _MinistryCard({
    required this.title,
    required this.description,
    required this.colors,
    required this.icon,
    this.dark = false,
  });

  final String title;
  final String description;
  final List<Color> colors;
  final IconData icon;
  final bool dark;

  @override
  Widget build(BuildContext context) {
    final foreground = dark ? Colors.white : AppColors.primaryBlue;
    final body = dark ? Colors.white70 : AppColors.mutedText;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 88,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              gradient: LinearGradient(
                colors: colors,
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Center(
              child: Icon(
                icon,
                color: dark ? Colors.white : Colors.white70,
                size: 34,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            title,
            style: TextStyle(
              color: foreground,
              fontSize: 16,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            description,
            style: TextStyle(
              color: body,
              fontSize: 11,
              height: 1.55,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: () {},
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.primaryBlue,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: const Text(
                'Detail Pelayanan',
                style: TextStyle(fontWeight: FontWeight.w800),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _JoinServiceCard extends StatelessWidget {
  const _JoinServiceCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.primaryBlue,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Mari Bergabung dalam Pelayanan',
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Temukan tempat terbaik bagi Anda untuk bertumbuh dan menjadi berkat bagi sesama.',
            style: TextStyle(
              color: Color(0xFFD7DBFF),
              fontSize: 12,
              height: 1.55,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 14),
          FilledButton(
            onPressed: () {},
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFFFFC42E),
              foregroundColor: AppColors.primaryBlue,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            child: const Text(
              'Daftar Sekarang',
              style: TextStyle(fontWeight: FontWeight.w800),
            ),
          ),
        ],
      ),
    );
  }
}
