import 'package:flutter/material.dart';

import '../../core/navigation/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../home/presentation/widgets/home_bottom_navigation.dart';

class RenunganScreen extends StatelessWidget {
  const RenunganScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.softBackground,
      bottomNavigationBar: const HomeBottomNavigation(selectedIndex: 1),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              _AlkitabHeader(),
              SizedBox(height: 18),
              _DailyVerseSection(),
              SizedBox(height: 18),
              _RenunganSection(),
              SizedBox(height: 16),
              _ReadingPlanTile(),
            ],
          ),
        ),
      ),
    );
  }
}

class _AlkitabHeader extends StatelessWidget {
  const _AlkitabHeader();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton(
          onPressed: () => Navigator.pushReplacementNamed(context, AppRoutes.home),
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(),
          icon: const Icon(
            Icons.menu_rounded,
            color: AppColors.primaryBlue,
            size: 18,
          ),
        ),
        const SizedBox(width: 8),
        const Expanded(
          child: Text(
            'Alkitab',
            style: TextStyle(
              color: AppColors.primaryBlue,
              fontSize: 15,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const Icon(
          Icons.search_rounded,
          color: Color(0xFFA3A7BF),
          size: 18,
        ),
      ],
    );
  }
}

class _DailyVerseSection extends StatelessWidget {
  const _DailyVerseSection();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: const [
            Expanded(
              child: Text(
                'AYAT ALKITAB HARIAN',
                style: TextStyle(
                  color: AppColors.accentGold,
                  fontSize: 9,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.2,
                ),
              ),
            ),
            Text(
              '24 Mei 2024',
              style: TextStyle(
                color: Color(0xFFBCBFD0),
                fontSize: 8,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 14),
          decoration: BoxDecoration(
            color: AppColors.primaryBlue,
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF131A61).withValues(alpha: 0.22),
                blurRadius: 18,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Container(
            padding: const EdgeInsets.fromLTRB(14, 14, 14, 12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.16),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Icon(
                  Icons.format_quote_rounded,
                  color: Color(0xFFFFD86A),
                  size: 20,
                ),
                SizedBox(height: 8),
                Text(
                  '"Sebab Aku ini mengetahui rancangan-rancangan apa yang ada pada-Ku mengenai kamu, demikianlah firman TUHAN."',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    height: 1.35,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                SizedBox(height: 12),
                Text(
                  'YEREMIA 29 : 11',
                  style: TextStyle(
                    color: Color(0xFFFFD86A),
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.1,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        const Row(
          children: [
            Expanded(
              child: _TestamentCard(
                icon: Icons.auto_stories_outlined,
                title: 'Perjanjian\nLama',
                count: '39 Kitab',
              ),
            ),
            SizedBox(width: 10),
            Expanded(
              child: _TestamentCard(
                icon: Icons.menu_book_rounded,
                title: 'Perjanjian Baru',
                count: '27 Kitab',
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _TestamentCard extends StatelessWidget {
  const _TestamentCard({
    required this.icon,
    required this.title,
    required this.count,
  });

  final IconData icon;
  final String title;
  final String count;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            color: AppColors.accentGold,
            size: 16,
          ),
          const SizedBox(height: 10),
          Text(
            title,
            style: const TextStyle(
              color: AppColors.textDark,
              fontSize: 12,
              fontWeight: FontWeight.w700,
              height: 1.25,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            count,
            style: const TextStyle(
              color: AppColors.mutedText,
              fontSize: 10,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _RenunganSection extends StatelessWidget {
  const _RenunganSection();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'RENUNGAN HARIAN',
          style: TextStyle(
            color: AppColors.accentGold,
            fontSize: 9,
            fontWeight: FontWeight.w800,
            letterSpacing: 1.2,
          ),
        ),
        const SizedBox(height: 6),
        const Text(
          'Harapan di Tengah\nBadai',
          style: TextStyle(
            color: AppColors.primaryBlue,
            fontSize: 18,
            height: 1.15,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 10),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(12, 12, 12, 14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFFE0DCEA).withValues(alpha: 0.35),
                blurRadius: 22,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  'https://images.unsplash.com/photo-1506744038136-46273834b3fb?q=80&w=1200&auto=format&fit=crop',
                  height: 150,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      height: 150,
                      color: AppColors.surfaceBlue,
                      alignment: Alignment.center,
                      child: const Icon(
                        Icons.image_outlined,
                        color: AppColors.mutedText,
                        size: 34,
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 14),
              const Text(
                'Kehidupan tidak selamanya tenang. Adakalanya badai datang tanpa diduga, menggoncang iman dan pengharapan kita. Namun, janji Tuhan tetap teguh. Ia bukan saja menyertai kita di saat tenang, tapi Ia adalah nahkoda yang setia di tengah badai yang paling besar sekalipun.\n\nKetika murid-murid ketakutan di tengah danau, Yesus berkata, "Tenanglah, ini Aku, jangan takut!" Kata-kata yang sama Ia ucapkan bagi kita hari ini.',
                style: TextStyle(
                  color: Color(0xFF7B7E8F),
                  fontSize: 11,
                  height: 1.7,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 12),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFF6F2FF),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text(
                  'Yohanes tidak hanya melihat pada keindahan bukit, melainkan pada kehadiran Kristus di dalam perahu kehidupan kita.',
                  style: TextStyle(
                    color: AppColors.primaryBlue,
                    fontSize: 10,
                    height: 1.5,
                    fontStyle: FontStyle.italic,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF3C9),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: const [
                    Icon(
                      Icons.workspace_premium_rounded,
                      color: Color(0xFFC59B17),
                      size: 18,
                    ),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'POKOK DOA\nKetenangan & Keteguhan Hati',
                        style: TextStyle(
                          color: Color(0xFF7D6106),
                          fontSize: 10,
                          height: 1.35,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () {},
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.primaryBlue,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Selesaikan Renungan',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ReadingPlanTile extends StatelessWidget {
  const _ReadingPlanTile();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: const Row(
        children: [
          Icon(
            Icons.event_note_outlined,
            color: AppColors.primaryBlue,
            size: 18,
          ),
          SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Rencana Baca',
                  style: TextStyle(
                    color: AppColors.primaryBlue,
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  'Lanjutkan: Matius Pasal 5',
                  style: TextStyle(
                    color: AppColors.mutedText,
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          Icon(
            Icons.chevron_right_rounded,
            color: Color(0xFFB4B8CA),
            size: 18,
          ),
        ],
      ),
    );
  }
}
