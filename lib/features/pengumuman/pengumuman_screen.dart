import 'package:flutter/material.dart';

import '../../core/navigation/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../home/presentation/widgets/home_bottom_navigation.dart';
import '../home/presentation/widgets/home_drawer.dart';
import '../home/presentation/widgets/home_header.dart';

class PengumumanScreen extends StatelessWidget {
  const PengumumanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const HomeDrawer(currentRoute: AppRoutes.pengumuman),
      bottomNavigationBar: const HomeBottomNavigation(selectedIndex: -1),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              HomeHeader(title: 'Pengumuman'),
              SizedBox(height: 26),
              _SectionLabel('LIPUTAN KHUSUS'),
              SizedBox(height: 14),
              _FeaturedAnnouncementCard(),
              SizedBox(height: 26),
              _SectionLabel('WARTA JEMAAT'),
              SizedBox(height: 14),
              _AnnouncementListCard(),
              SizedBox(height: 18),
              _VerseHighlightCard(),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: const TextStyle(
        color: AppColors.accentGold,
        fontSize: 10,
        fontWeight: FontWeight.w800,
        letterSpacing: 1.1,
      ),
    );
  }
}

class _FeaturedAnnouncementCard extends StatelessWidget {
  const _FeaturedAnnouncementCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Color(0x12000000),
            blurRadius: 22,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Container(
          height: 184,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color(0xFF7C5926),
                Color(0xFFAA874F),
                Color(0xFF7A5826),
              ],
            ),
          ),
          child: Stack(
            children: [
              Positioned.fill(
                child: Row(
                  children: List.generate(
                    12,
                    (index) => Expanded(
                      child: Container(
                        margin: EdgeInsets.only(
                          left: index == 0 ? 0 : 3,
                          right: index == 11 ? 0 : 3,
                        ),
                        color: Colors.black.withValues(
                          alpha: index.isEven ? 0.08 : 0.18,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 14,
                right: 14,
                bottom: 14,
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.96),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'PENGUMUMAN PENTING',
                        style: TextStyle(
                          color: Color(0xFFAE8C4C),
                          fontSize: 10,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.9,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Renovasi Area\nIbadah Utama',
                        style: TextStyle(
                          color: AppColors.primaryBlue,
                          fontSize: 26,
                          height: 1.05,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Persiapan kenyamanan jemaat menjelang perayaan Natal 2023. Ibadah akan dipindahkan sementara ke Aula Lt. 2.',
                        style: TextStyle(
                          color: AppColors.textBody,
                          fontSize: 12,
                          height: 1.45,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const Positioned(
                top: 14,
                right: 16,
                child: Text(
                  'Oct 24, 2023',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AnnouncementListCard extends StatelessWidget {
  const _AnnouncementListCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Color(0x11000000),
            blurRadius: 18,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: const Column(
        children: [
          _YouthBanner(),
          SizedBox(height: 14),
          _AnnouncementItem(
            tag: 'KEDATANGAN',
            date: '2 jam yang lalu',
            title: 'Pertemuan Kaum Muda (Youth)',
            body:
                'Sabtu, 28 Oktober 2023 di Aula Pemuda, Lantai 3. Seluruh pemuda diundang untuk hadir dan bersekutu.',
          ),
          Divider(height: 22, color: Color(0xFFE9EAF3)),
          _AnnouncementItem(
            tag: 'BERITA DUKA',
            date: 'Kemarin',
            title: 'Berpulangnya Bpk. Samuel Wijaya',
            body:
                'Segenap jemaat GPdI Sanctuary berduka atas berpulangnya salah satu penatua kita. Ibadah penghiburan diadakan malam ini pukul 19.00.',
          ),
          Divider(height: 22, color: Color(0xFFE9EAF3)),
          _AnnouncementItem(
            tag: 'PELAYANAN',
            date: '23 Okt 2023',
            title: 'Pendaftaran Kelas Katekisasi Baru',
            body:
                'Dibuka pendaftaran bagi jemaat yang rindu untuk dibaptis dan menerima pengajaran dasar iman Kristen.',
            actionLabel: 'LIHAT DETAIL',
          ),
        ],
      ),
    );
  }
}

class _YouthBanner extends StatelessWidget {
  const _YouthBanner();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 126,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF7D4C25), Color(0xFF1B395F)],
        ),
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.white.withValues(alpha: 0.10),
                    Colors.black.withValues(alpha: 0.18),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            left: 16,
            right: 16,
            bottom: 14,
            child: Container(
              height: 34,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.16),
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AnnouncementItem extends StatelessWidget {
  const _AnnouncementItem({
    required this.tag,
    required this.date,
    required this.title,
    required this.body,
    this.actionLabel,
  });

  final String tag;
  final String date;
  final String title;
  final String body;
  final String? actionLabel;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              tag,
              style: const TextStyle(
                color: AppColors.accentGold,
                fontSize: 10,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.8,
              ),
            ),
            const Spacer(),
            Text(
              date,
              style: const TextStyle(
                color: AppColors.mutedText,
                fontSize: 10,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Text(
          title,
          style: const TextStyle(
            color: AppColors.textDark,
            fontSize: 21,
            height: 1.15,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          body,
          style: const TextStyle(
            color: AppColors.textBody,
            fontSize: 12,
            height: 1.45,
          ),
        ),
        if (actionLabel != null) ...[
          const SizedBox(height: 10),
          Text(
            actionLabel!,
            style: const TextStyle(
              color: Color(0xFF5A6CFF),
              fontSize: 11,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.8,
            ),
          ),
        ],
      ],
    );
  }
}

class _VerseHighlightCard extends StatelessWidget {
  const _VerseHighlightCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(22, 28, 22, 24),
      decoration: BoxDecoration(
        color: AppColors.primaryBlue,
        borderRadius: BorderRadius.circular(22),
      ),
      child: const Column(
        children: [
          Icon(Icons.format_quote_rounded, color: AppColors.verseAccent),
          SizedBox(height: 10),
          Text(
            '"Segala perkara dapat kutanggung di dalam Dia yang memberi kekuatan kepadaku."',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              height: 1.35,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 14),
          Text(
            'FILIPI 4:13',
            style: TextStyle(
              color: AppColors.verseAccent,
              fontSize: 11,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.0,
            ),
          ),
        ],
      ),
    );
  }
}
