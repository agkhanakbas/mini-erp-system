import 'dart:io';
import 'package:MSB_Musteri_Platformu/acilisEkrani.dart';
import 'package:flutter/material.dart';
import 'package:window_size/window_size.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  if (Platform.isWindows) {
    _configureWindowForWindows();
  }
  runApp(const MyApp());
}

void _configureWindowForWindows() {
  const Size windowSize = Size(975, 1000);
  const Offset windowCenter = Offset(1000, 520);

  setWindowMaxSize(windowSize);
  setWindowMinSize(windowSize);
  setWindowFrame(Rect.fromCenter(
      center: windowCenter,
      width: windowSize.width,
      height: windowSize.height));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: AcilisEkrani(),
    );
  }
}
