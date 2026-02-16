import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scaner/core/di/injections.dart';
import 'package:scaner/feuture/home/presentation/cubit/scanner/scanner_cubit.dart';
import 'package:scaner/feuture/home/presentation/widget/home_screen_scanner.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<ScannerCubit>()..initCamera(),
      child: ScannerHomeScreen(),
    );
  }
}
