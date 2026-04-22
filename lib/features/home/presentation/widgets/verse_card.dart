import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

class VerseCard extends StatelessWidget {
  const VerseCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.primaryBlue,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryBlue.withValues(alpha: 0.18),
            blurRadius: 18,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Divider(
                  color: Colors.white38,
                  thickness: 1.2,
                  endIndent: 10,
                ),
              ),
              Text(
                'AYAT TAHUNAN 2024',
                style: TextStyle(
                  color: AppColors.verseAccent,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.8,
                ),
              ),
              Expanded(
                child: Divider(
                  color: Colors.white38,
                  thickness: 1.2,
                  indent: 10,
                ),
              ),
            ],
          ),
          SizedBox(height: 18),
          Text(
            '"Sebab Aku ini mengetahui\nrancangan-rancangan apa\nyang ada pada-Ku mengenai\nkamu, demikianlah firman\nTUHAN."',
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              height: 1.55,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 16),
          Text(
            'Yeremia 29:11',
            style: TextStyle(
              color: AppColors.verseSubtitle,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 4),
          Align(
            alignment: Alignment.bottomRight,
            child: Icon(
              Icons.auto_awesome_rounded,
              color: AppColors.verseAccent,
              size: 18,
            ),
          ),
        ],
      ),
    );
  }
}
