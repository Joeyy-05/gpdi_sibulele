import 'package:flutter/material.dart';

import '../../core/navigation/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../home/presentation/widgets/home_bottom_navigation.dart';
import '../home/presentation/widgets/home_drawer.dart';
import '../home/presentation/widgets/home_header.dart';

class JadwalIbadahScreen extends StatelessWidget {
  const JadwalIbadahScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const HomeDrawer(currentRoute: AppRoutes.jadwalIbadah),
      bottomNavigationBar: const HomeBottomNavigation(selectedIndex: -1),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              HomeHeader(title: 'Jadwal Ibadah'),
              SizedBox(height: 20),
              _SchedulePageHeader(),
              SizedBox(height: 18),
              _ServiceScheduleCard(
                title: 'Ibadah Raya',
                location: 'Ruang Ibadah Utama',
                time: '08:00 & 10:30',
                period: 'Setiap Minggu',
                badge: 'Minggu',
              ),
              SizedBox(height: 12),
              _ServiceScheduleCard(
                title: 'Ibadah Pemuda Remaja',
                location: 'Aula Pemuda, Lantai 2',
                time: '17:00',
                period: 'Setiap Sabtu',
              ),
              SizedBox(height: 12),
              _ServiceScheduleCard(
                title: 'Ibadah Puasa',
                location: 'Ruang Doa',
                time: '10:00',
                period: 'Setiap Jumat',
              ),
              SizedBox(height: 12),
              _ServiceScheduleCard(
                title: 'Ibadah Rayon Kota',
                location: 'Lokasi Bergilir',
                time: '19:00',
                period: 'Setiap Rabu',
              ),
              SizedBox(height: 22),
              _EventSectionHeader(),
              SizedBox(height: 12),
              _EventCard(
                date: '25 DESEMBER 2024',
                title: 'Natal Gereja',
                description:
                    'Rayakan kelahiran Sang Juru Selamat dalam ibadah natal dan perayaan kasih bersama seluruh jemaat GPdI.',
                buttonLabel: 'Detail Acara',
                gradientColors: [Color(0xFF18134F), Color(0xFF2B1E8B)],
                icon: Icons.celebration_outlined,
              ),
              SizedBox(height: 14),
              _EventCard(
                date: '10 JANUARI 2025',
                title: 'Bakti Sosial',
                description:
                    'Wujud nyata kasih kepada sesama melalui pembagian sembako dan pelayanan kesehatan gratis untuk masyarakat sekitar.',
                buttonLabel: 'Detail Acara',
                gradientColors: [Color(0xFF0C1B57), Color(0xFF1939A7)],
                icon: Icons.volunteer_activism_outlined,
              ),
              SizedBox(height: 12),
              _ScheduleNote(),
            ],
          ),
        ),
      ),
    );
  }
}

class _SchedulePageHeader extends StatelessWidget {
  const _SchedulePageHeader();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(
          child: Text(
            'Jadwal Ibadah',
            style: TextStyle(
              color: AppColors.primaryBlue,
              fontSize: 20,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: const Color(0xFFF2F2FF),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Text(
            'Mingguan',
            style: TextStyle(
              color: AppColors.mutedText,
              fontSize: 11,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }
}

class _ServiceScheduleCard extends StatelessWidget {
  const _ServiceScheduleCard({
    required this.title,
    required this.location,
    required this.time,
    required this.period,
    this.badge,
  });

  final String title;
  final String location;
  final String time;
  final String period;
  final String? badge;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    color: AppColors.primaryBlue,
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              if (badge != null)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEAE6FF),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    badge!,
                    style: const TextStyle(
                      color: AppColors.mutedText,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(
                Icons.location_on_outlined,
                size: 14,
                color: AppColors.mutedText,
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  location,
                  style: const TextStyle(
                    color: AppColors.mutedText,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const Icon(
                Icons.access_time_rounded,
                size: 16,
                color: AppColors.accentGold,
              ),
              const SizedBox(width: 6),
              Text(
                time,
                style: const TextStyle(
                  color: AppColors.primaryBlue,
                  fontSize: 13,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(width: 18),
              Text(
                period,
                style: const TextStyle(
                  color: AppColors.mutedText,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _EventSectionHeader extends StatelessWidget {
  const _EventSectionHeader();

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        Expanded(
          child: Text(
            'Event Gereja',
            style: TextStyle(
              color: AppColors.primaryBlue,
              fontSize: 20,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        Text(
          'Mendatang',
          style: TextStyle(
            color: AppColors.mutedText,
            fontSize: 11,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class _EventCard extends StatelessWidget {
  const _EventCard({
    required this.date,
    required this.title,
    required this.description,
    required this.buttonLabel,
    required this.gradientColors,
    required this.icon,
  });

  final String date;
  final String title;
  final String description;
  final String buttonLabel;
  final List<Color> gradientColors;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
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
            height: 136,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              gradient: LinearGradient(
                colors: gradientColors,
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Stack(
              children: [
                Positioned.fill(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      gradient: LinearGradient(
                        colors: [
                          Colors.white.withValues(alpha: 0.08),
                          Colors.transparent,
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                  ),
                ),
                Center(
                  child: Icon(
                    icon,
                    color: Colors.white.withValues(alpha: 0.85),
                    size: 48,
                  ),
                ),
                Positioned(
                  left: 12,
                  bottom: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.16),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      date,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Text(
            title,
            style: const TextStyle(
              color: AppColors.primaryBlue,
              fontSize: 18,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            description,
            style: const TextStyle(
              color: AppColors.mutedText,
              fontSize: 12,
              height: 1.55,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: () {},
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFFFFD86A),
                foregroundColor: AppColors.primaryBlue,
                elevation: 0,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: Text(
                '$buttonLabel  →',
                style: const TextStyle(fontWeight: FontWeight.w800),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ScheduleNote extends StatelessWidget {
  const _ScheduleNote();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.info_outline_rounded,
            size: 13,
            color: AppColors.mutedText,
          ),
          SizedBox(width: 6),
          Text(
            'Jadwal dapat berubah sesuai pengumuman gereja',
            style: TextStyle(
              color: AppColors.mutedText,
              fontSize: 10,
              fontStyle: FontStyle.italic,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
