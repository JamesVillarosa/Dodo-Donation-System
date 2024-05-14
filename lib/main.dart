import 'package:cmsc_23_project/providers/auth_provider.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => AuthProvider()),
      ],
      child: const MainApp(),
    ),
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: () async {
                    if (context.mounted) {
                      final credential = await context.read<AuthProvider>().signInWithGoogle();
                      //check if user exists in db and has a password.

                      //get user details from db

                      //link google and email password sign in
                      //await context.read<AuthProvider>().linkGoogleWithEmailPassword(credential?.user, email, password);
                    }
                },
                child: const Text('Sign in with google'),
              ),
              ElevatedButton(
                onPressed: () async {
                  if (context.mounted) {
                    await context.read<AuthProvider>().signOut();
                  }
                },
                child: const Text('Sign out'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
