/// App entry point - Initializes [Supabase] with the project URL and publishable
/// key, then launches [MyApp], which mounts [MaterialApp] with [AuthGate] as
/// its home screen.
library;

import 'package:flutter/material.dart';
import 'package:flutter_inventory/auth/auth_gate.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  // supabase setup
  await Supabase.initialize(
    publishableKey: "sb_publishable_LuJw4QDIYMLyddLjvHnJ6w_b-yyY4WM",
    url: "https://zkukenmkobubrevxowqv.supabase.co",
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: AuthGate(),
    );
  }
}
