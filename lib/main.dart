import 'package:flutter/material.dart';
import 'package:memo_book/pages/splash_screen.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(url: "https://ahnwujvcilczkjqkifca.supabase.co", anonKey: "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImFobnd1anZjaWxjemtqcWtpZmNhIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjAxMzU1NjksImV4cCI6MjA3NTcxMTU2OX0.ROmGsafqgahnSvJlC104rZu4Dgcdzm-jAU-Geb9mTjk");
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const SplashScreen(),
    );
  }
}