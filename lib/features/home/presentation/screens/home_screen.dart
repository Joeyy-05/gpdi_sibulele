import 'package:flutter/material.dart';

import '../../../../core/navigation/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../widgets/contact_card.dart';
import '../widgets/feature_grid.dart';
import '../widgets/home_bottom_navigation.dart';
import '../widgets/home_drawer.dart';
import '../widgets/home_header.dart';
import '../widgets/schedule_card.dart';
import '../widgets/verse_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const HomeDrawer(currentRoute: AppRoutes.home),
      bottomNavigationBar: const HomeBottomNavigation(selectedIndex: 0),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const HomeHeader(title: 'Beranda'),
              const SizedBox(height: 24),
              const _WelcomeSection(),
              const SizedBox(height: 22),
              const VerseCard(),
              const SizedBox(height: 18),
              ScheduleCard(
                onTap: () =>
                    Navigator.pushNamed(context, AppRoutes.jadwalIbadah),
              ),
              const SizedBox(height: 16),
              FeatureGrid(
                onProfilTap: () =>
                    Navigator.pushNamed(context, AppRoutes.profilGereja),
                onPelayananTap: () =>
                    Navigator.pushNamed(context, AppRoutes.pelayanan),
                onGaleriTap: () =>
                    Navigator.pushNamed(context, AppRoutes.galeri),
              ),
              const SizedBox(height: 18),
              const ContactCard(),
            ],
          ),
        ),
      ),
    );
  }
}

class _WelcomeSection extends StatelessWidget {
  const _WelcomeSection();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'SELAMAT DATANG',
          style: TextStyle(
            color: AppColors.accentGold,
            fontSize: 11,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.0,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            const Expanded(
              child: Text(
                'Shalom, Jemaat',
                style: TextStyle(
                  color: AppColors.primaryBlue,
                  fontSize: 31,
                  height: 1.1,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: AppColors.tealAccent,
                borderRadius: BorderRadius.circular(22),
              ),
              child: const Icon(
                Icons.bolt_rounded,
                color: AppColors.iconYellow,
                size: 26,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
