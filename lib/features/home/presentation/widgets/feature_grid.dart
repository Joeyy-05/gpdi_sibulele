import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

class FeatureGrid extends StatelessWidget {
  const FeatureGrid({
    super.key,
    this.onProfilTap,
    this.onPelayananTap,
    this.onGaleriTap,
  });

  final VoidCallback? onProfilTap;
  final VoidCallback? onPelayananTap;
  final VoidCallback? onGaleriTap;

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      childAspectRatio: 1.1,
      children: [
        FeatureCard(
          icon: Icons.church_outlined,
          title: 'Profil Gereja',
          iconColor: AppColors.accentGold,
          onTap: onProfilTap,
        ),
        FeatureCard(
          icon: Icons.volunteer_activism_outlined,
          title: 'Pelayanan',
          iconColor: AppColors.primaryBlue,
          onTap: onPelayananTap,
        ),
        FeatureCard(
          icon: Icons.photo_library_outlined,
          title: 'Galeri',
          iconColor: AppColors.mutedText,
          onTap: onGaleriTap,
        ),
        const FeatureCard(
          icon: Icons.campaign_outlined,
          title: 'Pengumuman',
          iconColor: AppColors.alert,
        ),
      ],
    );
  }
}

class FeatureCard extends StatelessWidget {
  const FeatureCard({
    super.key,
    required this.icon,
    required this.title,
    required this.iconColor,
    this.onTap,
  });

  final IconData icon;
  final String title;
  final Color iconColor;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surfaceLilac,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(16)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: iconColor, size: 18),
              ),
              const Spacer(),
              Text(
                title,
                style: const TextStyle(
                  color: Color(0xFF2D2F45),
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
