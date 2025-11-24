import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/theme_provider.dart';
import 'providers/auth_provider.dart';
import 'providers/sensor_provider.dart';
import 'providers/notification_provider.dart';
import 'screens/welcome_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => SensorProvider()),
        ChangeNotifierProvider(create: (_) => NotificationProvider()),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, child) {
          return MaterialApp(
            title: 'SmartRack Monitor',
            theme: ThemeData.light().copyWith(
              primaryColor: const Color(0xFF2E5BFF),
              scaffoldBackgroundColor: const Color(0xFFF8F9FC),
              appBarTheme: const AppBarTheme(
                backgroundColor: Colors.white,
                foregroundColor: Color(0xFF2E5BFF),
                elevation: 0,
              ),
              colorScheme: const ColorScheme.light(
                primary: Color(0xFF2E5BFF),
                secondary: Color(0xFF00D4AA),
              ),
              useMaterial3: true,
            ),
            darkTheme: ThemeData.dark().copyWith(
              primaryColor: const Color(0xFF2E5BFF),
              scaffoldBackgroundColor: const Color(0xFF0F1424),
              appBarTheme: const AppBarTheme(
                backgroundColor: Color(0xFF1A1F36),
                elevation: 0,
              ),
              colorScheme: const ColorScheme.dark(
                primary: Color(0xFF2E5BFF),
                secondary: Color(0xFF00D4AA),
              ),
              useMaterial3: true,
            ),
            themeMode: themeProvider.themeMode,
            home: const WelcomeScreen(),
            debugShowCheckedModeBanner: false,
          );
        },
      ),
    );
  }
}
