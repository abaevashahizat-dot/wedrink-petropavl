import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'theme/app_theme.dart';
import 'providers/auth_provider.dart';
import 'providers/cart_provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Вставь свои данные из Supabase: Project Settings -> API
  await Supabase.initialize(
    url: 'https://ТВОЙ_ПРОЕКТ.supabase.co',
    anonKey: 'ТВОЙ_ANON_KEY',
  );

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => CartProvider()),
      ],
      child: const WedrinkApp(),
    ),
  );
}

class WedrinkApp extends StatelessWidget {
  const WedrinkApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'WEDRINK Петропавловск',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const Scaffold(
        body: Center(child: Text('Базовый слой WEDRINK готов!')),
      ),
    );
  }
}
