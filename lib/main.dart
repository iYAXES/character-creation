import 'package:character_creation/screens/home/home_screen.dart';
import 'package:character_creation/services/character_store.dart';
import 'package:character_creation/theme/theme.dart';
import 'package:flutter/material.dart';

import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';
import 'firebase_options.dart';

// ...

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => CharacterStore(),
      child: MaterialApp(
        title: 'character creation',
        theme: primaryTheme,
        home: HomeScreen(),
      ),
    );
  }
}
