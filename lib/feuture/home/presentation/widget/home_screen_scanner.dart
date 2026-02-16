import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scaner/core/theme/colors.dart';
import 'package:scaner/core/theme/text_styles.dart';
import 'package:scaner/core/utils/constants/primary/conditional_builder.dart';
import 'package:scaner/core/utils/cubits/theme/theme_cubit.dart';
import 'package:scaner/feuture/home/presentation/cubit/scanner/scanner_cubit.dart';
import 'package:scaner/feuture/home/presentation/cubit/scanner/scanner_state.dart';
import 'package:scaner/feuture/home/presentation/widget/buttom_nav.dart';
import 'package:scaner/feuture/home/presentation/widget/home_card.dart';

class ScannerHomeScreen extends StatelessWidget {
  const ScannerHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeCubit, ThemeStates>(
      builder: (context, state) {
        return Scaffold(
          backgroundColor: ColorsManager.backgroundColor,
          appBar: AppBar(
            backgroundColor: ColorsManager.backgroundColor,
            elevation: 0,
            title: Text(
              'QR Code',
              style: TextStylesManager.bold16.copyWith(
                color: ColorsManager.primaryBlue,
              ),
            ),
            centerTitle: true,
          ),
          body: Stack(
            children: [
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  children: [
                    HomeCard(),
                    const Spacer(),
                    const BottomNavBar(),
                  ],
                ),
              ),
              BlocBuilder<ScannerCubit, ScannerState>(
                builder: (context, state) {
                  return ConditionalBuilder(
                    loadingState: state is ImageAnalyzing,
                    successBuilder: (_) => const SizedBox.shrink(),
                    loadingBuilder: (_) => Positioned.fill(
                      child: Container(
                        color: ColorsManager.backgroundColor.withValues(
                          alpha: 0.5,
                        ),
                        child: const Center(
                          child: CircularProgressIndicator(
                            color: ColorsManager.primaryBlue,
                            strokeWidth: 3,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
