import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scaner/core/utils/constants/primary/conditional_builder.dart';
import 'package:scaner/feuture/history/presentation/cubit/history/history_cubit.dart';
import 'package:scaner/feuture/history/presentation/cubit/history/history_state.dart';
import 'package:scaner/feuture/home/presentation/cubit/scanner/scanner_state.dart';
import 'package:scaner/core/theme/colors.dart';
import 'package:scaner/core/utils/constants/routes.dart';
import 'package:scaner/core/utils/extensions/context_extension.dart';
import 'package:scaner/feuture/history/presentation/widget/histort_tile.dart';

class HistoryScannar extends StatelessWidget {
  const HistoryScannar({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManager.backgroundColor,
      appBar: AppBar(
        title: Text(
          'History',
          style: TextStyle(
            color: ColorsManager.textColor,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: ColorsManager.cardColor,
        elevation: 0,
        iconTheme: IconThemeData(color: ColorsManager.iconColor),
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: ColorsManager.iconColor),
          onPressed: () => context.pop,
        ),
      ),
      body: BlocBuilder<HistoryCubit, HistoryState>(
        builder: (context, state) {
          return ConditionalBuilder(
            loadingState: state is HistoryLoading,
            emptyState: state is HistoryLoaded && state.scans.isEmpty,
            errorBuilder: (context) {
              final errorState = state as HistoryError;
              return Center(
                child: Text(
                  errorState.message,
                  style: TextStyle(color: ColorsManager.textSecondaryColor),
                ),
              );
            },
            errorState: state is HistoryError,
            successBuilder: (context) {
              final loadedState = state as HistoryLoaded;
              return ListView.builder(
                padding: const EdgeInsets.only(top: 8, bottom: 16),
                itemCount: loadedState.scans.length,
                itemBuilder: (context, index) {
                  final scan = loadedState.scans[index];

                  return HistoryTile(
                    title: scan.details.appName,
                    subtitle: scan.type.displayName,
                    imagePath: scan.imagePath,
                    onTap: () {
                      context.push(
                        Routes.resultScreen,
                        arguments: ImageAnalysisSuccess(
                          appName: scan.details.appName,
                          description: scan.details.description,
                          imageFile: File(scan.imagePath),
                          link: scan.details.link,
                        ),
                      );
                    },
                    onDelete: () {
                      context.read<HistoryCubit>().deleteScan(scan.id);
                    },
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
