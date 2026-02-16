import 'package:scaner/feuture/home/presentation/cubit/scanner/scanner_state.dart';
import 'package:flutter/material.dart';
import 'package:scaner/feuture/history/presentation/screen/history_screen.dart';
import 'package:scaner/feuture/home/presentation/screen/home_screen.dart';
import 'package:scaner/feuture/result/presentation/screen/result_screen.dart';

class Routes {
  static const String home = "/home";
  static const String history = "/history";
  static const String resultScreen = "/resultScreen";

  static Map<String, WidgetBuilder> get routes => {
    home: (context) => const HomeScreen(),
    history: (context) => const HistoryScreen(),
    resultScreen: (context) {
      final args =
          ModalRoute.of(context)!.settings.arguments as ImageAnalysisSuccess;
      return ScannerResultScreen(
        appName: args.appName,
        description: args.description,
        imageFile: args.imageFile,
        link: args.link,
      );
    },
  };
}
