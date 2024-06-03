  import 'package:cmsc_23_project/api/notification_api.dart';
  import 'package:cmsc_23_project/providers/donation_drive_provider.dart';
  import 'package:cmsc_23_project/providers/organization_provider.dart';
  import 'package:cmsc_23_project/providers/storage_provider.dart';
  import 'package:cmsc_23_project/providers/user_auth_provider.dart';
  import 'package:cmsc_23_project/providers/user_provider.dart';
  import 'package:cmsc_23_project/providers/donation_provider.dart';
  import 'package:firebase_auth/firebase_auth.dart';
  import 'package:firebase_messaging/firebase_messaging.dart';
  import 'package:flutter/material.dart';
  import 'package:firebase_core/firebase_core.dart';
  import 'package:provider/provider.dart';
  import 'firebase_options.dart';

  import '../screens/login.dart';
  import '../screens/homepage.dart';

  import 'package:cmsc_23_project/components/notifications.dart';

  void main() async {
    WidgetsFlutterBinding.ensureInitialized();
    
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );

    await NotificationHelper.setupNotification();
    await NotificationService.initializedNotification();


    runApp(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (context) => UserAuthProvider()),
          ChangeNotifierProvider(create: (context) => OrganizationProvider()),
          ChangeNotifierProvider(create: (context) => DonationDriveProvider()),
          ChangeNotifierProvider(create: (context) => StorageProvider()),
          ChangeNotifierProvider(create: (context) => UserProvider()),
          ChangeNotifierProvider(create: (context) => DonationProvider()),
        ],
        child: const MainApp(),
      ),
    );
  }
  
  requestNotificationPermission() {
  }

  class MainApp extends StatelessWidget {
    const MainApp({super.key});

    @override
    Widget build(BuildContext context) {
      NotificationService.configureFirebaseMessaging(context);
      //context.read<UserAuthProvider>().signOut();
      return MaterialApp(
        title: 'Project',
        initialRoute: '/',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            // brightness: MediaQuery.platformBrightnessOf(context),
            seedColor: const Color(0xFF23BE61),
          ),
          primaryColor: const Color(0xFF23BE61),
        ),
        routes: {
          '/': (context) => const HomePage(),
          '/login': (context) => const LoginPage(),
        },
      );
    }
  }