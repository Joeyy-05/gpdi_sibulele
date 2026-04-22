import 'package:flutter/material.dart';

import '../../core/navigation/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../home/presentation/widgets/home_bottom_navigation.dart';
import '../home/presentation/widgets/home_drawer.dart';

class GaleriScreen extends StatelessWidget {
  const GaleriScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const HomeDrawer(currentRoute: AppRoutes.galeri),
      bottomNavigationBar: const HomeBottomNavigation(selectedIndex: -1),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              _GalleryHeader(),
              SizedBox(height: 18),
              Text(
                'KATEGORI EKSPLORASI',
                style: TextStyle(
                  color: AppColors.accentGold,
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1,
                ),
              ),
              SizedBox(height: 12),
              _CategoryRow(),
              SizedBox(height: 18),
              _GalleryGrid(),
            ],
          ),
        ),
      ),
    );
  }
}

class _GalleryHeader extends StatelessWidget {
  const _GalleryHeader();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton(
          onPressed: () => Scaffold.of(context).openDrawer(),
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(),
          icon: const Icon(
            Icons.menu_rounded,
            color: AppColors.primaryBlue,
            size: 20,
          ),
        ),
        const SizedBox(width: 10),
        const Expanded(
          child: Text(
            'Galeri',
            style: TextStyle(
              color: AppColors.primaryBlue,
              fontSize: 26,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        const Icon(Icons.search_rounded, color: AppColors.mutedText, size: 22),
      ],
    );
  }
}

class _CategoryRow extends StatelessWidget {
  const _CategoryRow();

  @override
  Widget build(BuildContext context) {
    return const SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _CategoryChip(label: 'Semua', selected: true),
          SizedBox(width: 10),
          _CategoryChip(label: 'Ibadah Minggu'),
          SizedBox(width: 10),
          _CategoryChip(label: 'Kegiatan Pemuda'),
        ],
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  const _CategoryChip({required this.label, this.selected = false});

  final String label;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
      decoration: BoxDecoration(
        color: selected ? AppColors.primaryBlue : Colors.white,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: selected ? Colors.white : AppColors.mutedText,
          fontSize: 13,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _GalleryGrid extends StatelessWidget {
  const _GalleryGrid();

  @override
  Widget build(BuildContext context) {
    const items = [
      (
        title: 'Kedalaman Ibadah',
        category: 'IBADAH MINGGU',
        colors: [Color(0xFF7A5630), Color(0xFF2E1C0B)],
        icon: Icons.church_rounded,
      ),
      (
        title: 'Berbagi Kasih',
        category: 'BAKTI SOSIAL',
        colors: [Color(0xFFF1C885), Color(0xFF8F5A2B)],
        icon: Icons.volunteer_activism_rounded,
      ),
      (
        title: 'Paduan Suara Natal',
        category: 'NATAL 2024',
        colors: [Color(0xFF684219), Color(0xFF0E0B08)],
        icon: Icons.mic_external_on_rounded,
      ),
      (
        title: 'Retret Kepemimpinan',
        category: 'KEGIATAN PEMUDA',
        colors: [Color(0xFF87B155), Color(0xFF36522A)],
        icon: Icons.groups_rounded,
      ),
      (
        title: 'Diskusi Pemuda',
        category: 'KEGIATAN PEMUDA',
        colors: [Color(0xFF84553B), Color(0xFF2C1B12)],
        icon: Icons.forum_rounded,
      ),
      (
        title: 'Saat Teduh',
        category: 'IBADAH MINGGU',
        colors: [Color(0xFF5A472D), Color(0xFF151210)],
        icon: Icons.auto_stories_rounded,
      ),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: items.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 14,
        mainAxisSpacing: 14,
        childAspectRatio: 0.66,
      ),
      itemBuilder: (context, index) {
        final item = items[index];
        return _GalleryCard(
          title: item.title,
          category: item.category,
          colors: item.colors,
          icon: item.icon,
        );
      },
    );
  }
}

class _GalleryCard extends StatelessWidget {
  const _GalleryCard({
    required this.title,
    required this.category,
    required this.colors,
    required this.icon,
  });

  final String title;
  final String category;
  final List<Color> colors;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 170,
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(16),
              ),
              gradient: LinearGradient(
                colors: colors,
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            child: Center(
              child: Icon(
                icon,
                color: Colors.white.withValues(alpha: 0.85),
                size: 40,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(10, 12, 10, 4),
            child: Text(
              title,
              style: const TextStyle(
                color: AppColors.primaryBlue,
                fontSize: 14,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(10, 0, 10, 12),
            child: Text(
              category,
              style: const TextStyle(
                color: AppColors.mutedText,
                fontSize: 11,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
