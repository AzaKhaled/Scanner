import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scaner/core/theme/colors.dart';
import 'package:scaner/core/utils/cubits/theme/theme_cubit.dart';
import 'package:scaner/core/utils/extensions/context_extension.dart';
import 'package:scaner/feuture/home/presentation/cubit/scanner/scanner_cubit.dart';
import 'package:scaner/feuture/home/presentation/cubit/scanner/scanner_state.dart';
import 'package:scaner/core/utils/constants/routes.dart';

class BottomNavBar extends StatelessWidget {
  const BottomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeCubit, ThemeStates>(
      builder: (context, themeState) {
        final themeCubit = context.read<ThemeCubit>();
        return BlocBuilder<ScannerCubit, ScannerState>(
          builder: (context, state) {
            final cubit = context.read<ScannerCubit>();

            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 25),
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
              decoration: BoxDecoration(
                color: themeCubit.isDarkMode
                    ? ColorsManager.darkNav
                    : ColorsManager.lightCard,
                borderRadius: BorderRadius.circular(40),
                boxShadow: [
                  if (!themeCubit.isDarkMode)
                    BoxShadow(
                      color: Colors.grey.withValues(alpha: 0.2),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    onPressed: () {
                      context.push<Object>(Routes.history);
                    },
                    icon: Icon(
                      Icons.history,
                      color: ColorsManager.iconColor,
                      size: 26,
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      themeCubit.changeTheme();
                    },
                    icon: Icon(
                      themeCubit.isDarkMode
                          ? Icons.dark_mode
                          : Icons.light_mode,
                      color: ColorsManager.iconColor,
                      size: 26,
                    ),
                  ),
                  // Scan Button
                  GestureDetector(
                    onTap: () async {
                      await cubit.captureImage();

                      if (cubit.state is ImageCaptured) {
                        await cubit.analyzeImage(
                          (cubit.state as ImageCaptured).imageFile,
                        );
                      }
                    },
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: ColorsManager.primaryBlue.withValues(alpha: 0.9),
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: ColorsManager.primaryBlue.withValues(
                              alpha: 0.4,
                            ),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.qr_code_scanner,
                        color: Colors.white,
                        size: 28,
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
