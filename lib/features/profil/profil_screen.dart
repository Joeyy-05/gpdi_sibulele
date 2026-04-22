import 'package:flutter/material.dart';

import '../../core/navigation/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../home/presentation/widgets/home_bottom_navigation.dart';
import '../home/presentation/widgets/home_drawer.dart';

class ProfilScreen extends StatelessWidget {
  const ProfilScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.softBackground,
      drawer: HomeDrawer(currentRoute: AppRoutes.profil),
      bottomNavigationBar: const HomeBottomNavigation(selectedIndex: 2),
      body: Stack(
        children: [
          const _BackgroundDecorations(),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(22, 10, 22, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  _ProfilHeader(),
                  SizedBox(height: 18),
                  _LoginCard(),
                  SizedBox(height: 32),
                  _ChurchImageCard(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BackgroundDecorations extends StatelessWidget {
  const _BackgroundDecorations();

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Stack(
        children: [
          Positioned(
            top: 92,
            left: -110,
            child: Container(
              width: 220,
              height: 220,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.78),
              ),
            ),
          ),
          Positioned(
            top: 250,
            right: -96,
            child: Container(
              width: 190,
              height: 190,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFFE8E2F6).withValues(alpha: 0.48),
              ),
            ),
          ),
          Positioned(
            bottom: 76,
            right: -118,
            child: Container(
              width: 240,
              height: 240,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.72),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfilHeader extends StatelessWidget {
  const _ProfilHeader();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Builder(
          builder: (context) => IconButton(
            onPressed: () => Scaffold.of(context).openDrawer(),
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
            icon: const Icon(
              Icons.menu_rounded,
              color: AppColors.primaryBlue,
              size: 28,
            ),
          ),
        ),
        const SizedBox(width: 10),
        const Text(
          'Profil',
          style: TextStyle(
            color: AppColors.primaryBlue,
            fontSize: 26,
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    );
  }
}

class _LoginCard extends StatelessWidget {
  const _LoginCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(24, 28, 24, 26),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFB7B2D9).withValues(alpha: 0.14),
            blurRadius: 30,
            offset: const Offset(0, 14),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            width: 96,
            height: 96,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.surfaceLilac,
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFFBBB5DE).withValues(alpha: 0.18),
                  blurRadius: 22,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: const Icon(
              Icons.account_circle_outlined,
              size: 54,
              color: Color(0xFF8D8CC9),
            ),
          ),
          const SizedBox(height: 28),
          const Text(
            'Anda Belum\nMasuk',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AppColors.textDark,
              fontSize: 28,
              fontWeight: FontWeight.w800,
              height: 1.15,
            ),
          ),
          const SizedBox(height: 18),
          const Text(
            'Silakan login untuk mengakses fitur\nlengkap seperti rencana baca Alkitab\npersonal, pendaftaran pelayanan,\ndan informasi jemaat.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Color(0xFF74778B),
              fontSize: 15,
              fontWeight: FontWeight.w500,
              height: 1.55,
            ),
          ),
          const SizedBox(height: 30),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: () =>
                  Navigator.pushNamed(context, AppRoutes.login),
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.primaryBlue,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 18),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'Login / Masuk',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
          const SizedBox(height: 56),
          const Text(
            'GEREJA PANTEKOSTA DI INDONESIA',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AppColors.accentGold,
              fontSize: 11,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.8,
            ),
          ),
        ],
      ),
    );
  }
}

class _ChurchImageCard extends StatelessWidget {
  const _ChurchImageCard();

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: ColorFiltered(
        colorFilter: const ColorFilter.mode(
          Color(0xCCF6F3FA),
          BlendMode.lighten,
        ),
        child: Image.network(
          'https://images.unsplash.com/photo-1519491050282-cf00c82424b4?q=80&w=1200&auto=format&fit=crop',
          height: 158,
          width: double.infinity,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return Container(
              height: 158,
              width: double.infinity,
              color: Colors.white,
              alignment: Alignment.center,
              child: const Icon(
                Icons.image_not_supported_outlined,
                color: Color(0xFFBBB7CC),
                size: 36,
              ),
            );
          },
        ),
      ),
    );
  }
}
