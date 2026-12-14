/// Auth Gate - decides which screen to show based on authentication state.
/// Listens continuously to Supabase auth changes and routes the user:
///
/// - While loading        -> shows a [CircularProgressIndicator]
/// - Unauthenticated      -> shows [LoginScreen]
/// - Authenticated        -> shows [InventoryScreen]
library;

import 'package:flutter/material.dart';
import 'package:flutter_inventory/screens/log_in.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../screens/inventory.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      // Listen to auth state changes
      stream: Supabase.instance.client.auth.onAuthStateChange,

      // Build appropriate screen based on auth state
      builder: (context, snapshot) {
        // loading
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        // Check for current valid session
        final session = snapshot.hasData ? snapshot.data!.session : null;

        // If valid session - navigate to inventory screen
        if (session != null) {
          return const InventoryScreen();
        } else {
          return const LoginScreen();
        }
      },
    );
  }
}
