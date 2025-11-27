import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'login_page.dart';
import 'home_page.dart';
import 'splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();


  await Supabase.initialize(
    url: 'https://tgqlrwunacqylgtdvcfi.supabase.co',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InRncWxyd3VuYWNxeWxndGR2Y2ZpIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjM0OTk1NDksImV4cCI6MjA3OTA3NTU0OX0.DdDwsm5rvAA57nxKSUy1C_30iNqZ4sOOWSPhNAoJXro',
  );

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return StreamBuilder<AuthState>(
      stream: Supabase.instance.client.auth.onAuthStateChange,
      builder: (context, snapshot) {
        final data = snapshot.data;

        if (data == null) {
          return MaterialApp(home: SplashScreen()); // <-- removed const
        }

        final session = data.session;

        if (session != null) {
          return MaterialApp(home: HomePage()); // <-- removed const
        }

        return MaterialApp(home: LoginPage()); // <-- removed const
      },
    );
  }
}

