import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scaner/core/theme/colors.dart';
import 'package:scaner/core/utils/constants/primary/conditional_builder.dart';
import 'package:scaner/core/utils/extensions/context_extension.dart';
import 'package:scaner/feuture/home/presentation/cubit/scanner/scanner_cubit.dart';
import 'package:scaner/feuture/home/presentation/cubit/scanner/scanner_state.dart';
import 'package:scaner/core/utils/constants/routes.dart';

class HomeCard extends StatelessWidget {
  HomeCard({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ScannerCubit, ScannerState>(
      listener: (context, state) {
        if (state is ImageAnalysisSuccess) {
          context.push(Routes.resultScreen, arguments: state);
          context.read<ScannerCubit>().resetScanner();
        }

        if (state is ImageAnalysisFailed) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.message)));
          context.read<ScannerCubit>().resetScanner();
        }
      },
      builder: (context, state) {
        final cubit = context.read<ScannerCubit>();

        return Container(
          width: MediaQuery.of(context).size.width * 0.88,
          padding: const EdgeInsets.all(25),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: ColorsManager.cardColor,
            boxShadow: [
              BoxShadow(
                color: ColorsManager.cardColor,
              ),
            ],
          ),

          child: Column(
            children: [
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: ColorsManager.backgroundColor.withValues(alpha: 0.1),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      ConditionalBuilder(
                        loadingState: state is ScannerInitial,
                        errorState: state is ScannerError,
                        successBuilder: (context) {
                          if (cubit.controller == null ||
                              !cubit.controller!.value.isInitialized) {
                            return const Center(
                              child: CircularProgressIndicator(),
                            );
                          }
                          return CameraPreview(cubit.controller!);
                        },
                        errorBuilder: (context) {
                          final errorState = state as ScannerError;
                          return Center(
                            child: Text(
                              errorState.message,
                              style: const TextStyle(color: Colors.red),
                            ),
                          );
                        },
                        loadingBuilder: (context) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        },
                      ),

                      Positioned(
                        top: 200,
                        left: 20,
                        right: 20,
                        child: Container(
                          height: 2,
                          color: Colors.blueAccent.withValues(alpha: 0.8),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
