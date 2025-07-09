import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:seepco_house/Screens/Home/home.dart';
import 'package:seepco_house/services/character_store.dart';
import 'package:seepco_house/theme.dart';
//Firebase
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(ChangeNotifierProvider(
    create: (context) => CharacterStore(),
    child: MaterialApp(
      home: HomeScreen(),
      theme: primaryTheme,
    ),
  ));
}
