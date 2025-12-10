import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'auth/splash_screen.dart';

const String SUPABASE_URL = 'https://tgqlrwunacqylgtdvcfi.supabase.co'; // <- replace if different
const String SUPABASE_ANON_KEY = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InRncWxyd3VuYWNxeWxndGR2Y2ZpIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjM0OTk1NDksImV4cCI6MjA3OTA3NTU0OX0.DdDwsm5rvAA57nxKSUy1C_30iNqZ4sOOWSPhNAoJXro'; // <- replace with your anon key

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: SUPABASE_URL,
    anonKey: SUPABASE_ANON_KEY,
  );

  // Lock orientation (optional)
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CFE Quiz',
      home: SplashScreen(),
    );
  }
}
