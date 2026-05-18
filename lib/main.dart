import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// Tambahkan package:kontrakan_apl/ di depan semua file lokal
import 'package:kontrakan_apl/core/app_theme.dart';
import 'package:kontrakan_apl/providers/unit_provider.dart';
import 'package:kontrakan_apl/views/dashboard/dashboard_screen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => UnitProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Kost Pintar',
      theme: AppTheme.lightTheme,
      // Pastikan file dashboard_screen.dart juga sudah diperbaiki import-nya
      home: DashboardScreen(),
    );
  }
}