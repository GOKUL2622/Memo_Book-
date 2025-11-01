import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:memo_book/pages/login_page.dart';
import 'package:memo_book/pages/home_page.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
        stream: Supabase.instance.client.auth.onAuthStateChange,
        builder:(context, snapshot){
          if(snapshot.connectionState == ConnectionState.waiting){
            return const Scaffold(
              body: Center(
                  child: CircularProgressIndicator()),
            );
          }

          final session = snapshot.hasData? snapshot.data!.session : null;

          if(session != null){
            return HomePage(); // Navigate to HomePage when logged in
          }
          else{
            return LoginPage(); // Navigate to LoginPage when not logged in
          }
        }
    );
  }
}