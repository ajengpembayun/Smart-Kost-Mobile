
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'data/complaint_data.dart';
import 'screens/role_selection_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  const supabaseKey = String.fromEnvironment(
    'SUPABASE_PUBLISHABLE_KEY',
  );

  if (supabaseKey.isEmpty) {
    throw StateError('SUPABASE_PUBLISHABLE_KEY belum diatur.');
  }

  await Supabase.initialize(
    url: 'https://qahsbqahkvvcvbjypgsq.supabase.co',
    publishableKey: supabaseKey,
  );

  final complaintData = ComplaintData();

  runApp(
    SmartKostApp(
      complaintData: complaintData,
    ),
  );
}

class SmartKostApp extends StatelessWidget {
  final ComplaintData complaintData;

  const SmartKostApp({
    super.key,
    required this.complaintData,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Smart Kost',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0B1F4D),
          primary: const Color(0xFF0B1F4D),
          secondary: const Color(0xFF1D4ED8),
          surface: Colors.white,
        ),
        scaffoldBackgroundColor: const Color(0xFFF8FAFC),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Color(0xFF0B1F4D),
          elevation: 0,
          centerTitle: false,
        ),
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF0B1F4D),
            foregroundColor: Colors.white,
            elevation: 0,
            padding: const EdgeInsets.symmetric(
              horizontal: 24,
              vertical: 16,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
        ),
      ),
      home: RoleSelectionScreen(
        complaintData: complaintData,
      ),
    );
  }
}
