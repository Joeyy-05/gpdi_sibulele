import 'package:flutter/material.dart';

import 'core/navigation/app_routes.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/login_screen.dart';
import 'features/galeri/galeri_screen.dart';
import 'features/jadwal_ibadah/jadwal_ibadah_screen.dart';
import 'features/pelayanan/pelayanan_screen.dart';
import 'features/pengumuman/pengumuman_screen.dart';
import 'features/profil/profil_screen.dart';
import 'features/profil_gereja/profil_gereja_screen.dart';
import 'features/renungan/renungan_screen.dart';
import 'features/home/presentation/screens/home_screen.dart';

class GpdiSibuleleApp extends StatelessWidget {
  const GpdiSibuleleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'GPDI Sibulele',
      theme: AppTheme.lightTheme,
      initialRoute: AppRoutes.home,
      routes: {
        AppRoutes.home: (_) => const HomeScreen(),
        AppRoutes.alkitab: (_) => const RenunganScreen(),
        AppRoutes.login: (_) => const LoginScreen(),
        AppRoutes.jadwalIbadah: (_) => const JadwalIbadahScreen(),
        AppRoutes.profilGereja: (_) => const ProfilGerejaScreen(),
        AppRoutes.pelayanan: (_) => const PelayananScreen(),
        AppRoutes.galeri: (_) => const GaleriScreen(),
        AppRoutes.pengumuman: (_) => const PengumumanScreen(),
        AppRoutes.profil: (_) => const ProfilScreen(),
      },
    );
  }
}
