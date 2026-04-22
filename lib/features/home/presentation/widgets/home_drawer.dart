import 'package:flutter/material.dart';

import '../../../../core/navigation/app_routes.dart';
import '../../../../core/theme/app_colors.dart';

class HomeDrawer extends StatelessWidget {
  const HomeDrawer({super.key, required this.currentRoute});

  final String currentRoute;

  @override
  Widget build(BuildContext context) {
    return Drawer(
      width: 300,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
      ),
      child: Container(
        color: AppColors.primaryBlue,
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),
            const _DrawerProfileHeader(),
            const SizedBox(height: 28),
            _DrawerMenuList(currentRoute: currentRoute),
            const Spacer(),
            _DrawerLoginButton(currentRoute: currentRoute),
          ],
        ),
      ),
    );
  }
}

class _DrawerProfileHeader extends StatelessWidget {
  const _DrawerProfileHeader();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 54,
          height: 54,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.accentGold, width: 2),
          ),
          child: ClipOval(
            child: Container(
              color: const Color(0xFF24408C),
              child: const Icon(Icons.person, color: Colors.white, size: 28),
            ),
          ),
        ),
        const SizedBox(width: 14),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Syalom',
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: AppColors.accentGold,
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                ),
              ),
              SizedBox(height: 2),
              Text(
                'Selamat Datang di GPdI',
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: Color(0xFF98A0D9),
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _DrawerMenuList extends StatelessWidget {
  const _DrawerMenuList({required this.currentRoute});

  final String currentRoute;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        DrawerMenuItem(
          icon: Icons.home_rounded,
          label: 'Beranda',
          selected: currentRoute == AppRoutes.home,
          onTap: () => _navigate(context, AppRoutes.home),
        ),
        const SizedBox(height: 8),
        DrawerMenuItem(
          icon: Icons.calendar_today_outlined,
          label: 'Jadwal Ibadah',
          selected: currentRoute == AppRoutes.jadwalIbadah,
          onTap: () => _navigate(context, AppRoutes.jadwalIbadah),
        ),
        const SizedBox(height: 8),
        DrawerMenuItem(
          icon: Icons.church_outlined,
          label: 'Profil Gereja',
          selected: currentRoute == AppRoutes.profilGereja,
          onTap: () => _navigate(context, AppRoutes.profilGereja),
        ),
        const SizedBox(height: 8),
        DrawerMenuItem(
          icon: Icons.groups_2_outlined,
          label: 'Pelayanan',
          selected: currentRoute == AppRoutes.pelayanan,
          onTap: () => _navigate(context, AppRoutes.pelayanan),
        ),
        const SizedBox(height: 8),
        DrawerMenuItem(
          icon: Icons.photo_library_outlined,
          label: 'Galeri',
          selected: currentRoute == AppRoutes.galeri,
          onTap: () => _navigate(context, AppRoutes.galeri),
        ),
        const SizedBox(height: 8),
        DrawerMenuItem(
          icon: Icons.campaign_outlined,
          label: 'Pengumuman',
          selected: currentRoute == AppRoutes.pengumuman,
          onTap: () => _navigate(context, AppRoutes.pengumuman),
        ),
      ],
    );
  }

  void _navigate(BuildContext context, String route) {
    Navigator.pop(context);
    if (currentRoute == route) {
      return;
    }

    Navigator.pushReplacementNamed(context, route);
  }
}

class DrawerMenuItem extends StatelessWidget {
  const DrawerMenuItem({
    super.key,
    required this.icon,
    required this.label,
    this.selected = false,
    this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final itemColor = selected
        ? AppColors.iconYellow
        : Colors.white.withValues(alpha: 0.78);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
          decoration: BoxDecoration(
            color: selected
                ? Colors.white.withValues(alpha: 0.12)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Row(
            children: [
              Icon(icon, color: itemColor, size: 22),
              const SizedBox(width: 14),
              Expanded(
                child: Text(
                  label,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: itemColor,
                    fontSize: 16,
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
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

class _DrawerLoginButton extends StatelessWidget {
  const _DrawerLoginButton({required this.currentRoute});

  final String currentRoute;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: FilledButton.icon(
        onPressed: () {
          Navigator.pop(context);
          if (currentRoute != AppRoutes.login) {
            Navigator.pushNamed(context, AppRoutes.login);
          }
        },
        style: FilledButton.styleFrom(
          backgroundColor: const Color(0xFFFFC42E),
          foregroundColor: AppColors.primaryBlue,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        icon: const Icon(Icons.login_rounded),
        label: const Text(
          'Login',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
        ),
      ),
    );
  }
}
