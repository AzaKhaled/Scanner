import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scaner/core/di/injections.dart';
import 'package:scaner/feuture/history/presentation/cubit/history/history_cubit.dart';
import 'package:scaner/feuture/history/presentation/widget/history_scannar.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<HistoryCubit>()..loadHistory(),
      child: const HistoryScannar(),
    );
  }
}
