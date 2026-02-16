// import 'dart:io';

// import 'package:flutter/material.dart';
// import 'package:scaner/core/theme/colors.dart';
// import 'package:scaner/core/theme/text_styles.dart';
// import 'package:scaner/core/utils/constants/spacing.dart';
// import 'package:scaner/core/utils/extensions/context_extension.dart';
// import 'package:url_launcher/url_launcher.dart';

// class ScannerResultScreen extends StatelessWidget {
//   final String appName;
//   final String description;
//   final File imageFile;
//   final String link;
//   const ScannerResultScreen({
//     super.key,
//     required this.appName,
//     required this.description,
//     required this.imageFile,
//     required this.link,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF4F7FF),
//       appBar: AppBar(
//         backgroundColor: Colors.transparent,
//         elevation: 0,
//         title: const Text("Scan Result", style: TextStyle(color: Colors.black)),
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black),
//           onPressed: () => context.pop,
//         ),
//         iconTheme: const IconThemeData(color: Colors.black),
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(20),
//         child: Column(
//           children: [
//             /// App Info Card
//             Container(
//               width: double.infinity,
//               padding: const EdgeInsets.all(20),
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.circular(24),
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.black.withValues(alpha: 0.05),
//                     blurRadius: 20,
//                   ),
//                 ],
//               ),
//               child: Column(
//                 children: [
//                   ClipRRect(
//                     borderRadius: BorderRadius.circular(16),
//                     child: Image.file(
//                       imageFile,
//                       height: 120,
//                       width: 120,
//                       fit: BoxFit.cover,
//                     ),
//                   ),
//                   verticalSpace12,
//                   Text(appName, style: TextStylesManager.bold22),
//                   verticalSpace6,
//                   Container(
//                     padding: const EdgeInsets.symmetric(
//                       horizontal: 12,
//                       vertical: 4,
//                     ),
//                     decoration: BoxDecoration(
//                       color: const Color(0xFF4B5EFC).withValues(alpha: 0.1),
//                       borderRadius: BorderRadius.circular(20),
//                     ),
//                     child: Text(
//                       "Detected by AI",
//                       style: TextStylesManager.regular12.copyWith(
//                         color: ColorsManager.primaryBlue,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),

//             verticalSpace20,

//             // ... داخل build() بعد الـ Description Card
//             if (link.isNotEmpty)
//               GestureDetector(
//                 onTap: () async {
//                   final uri = Uri.parse(link); // الرابط اللي جاي من AI
//                   if (await canLaunchUrl(uri)) {
//                     await launchUrl(uri, mode: LaunchMode.externalApplication);
//                   } else {
//                     debugPrint("❌ Cannot open URL: $link");
//                     ScaffoldMessenger.of(
//                       context,
//                     ).showSnackBar(SnackBar(content: Text('Cannot open URL')));
//                   }
//                 },

//                 child: Container(
//                   width: double.infinity,
//                   padding: const EdgeInsets.all(16),
//                   margin: const EdgeInsets.only(top: 16),
//                   decoration: BoxDecoration(
//                     color: Colors.blue.withOpacity(0.1),
//                     borderRadius: BorderRadius.circular(16),
//                   ),
//                   child: Text(
//                     link,
//                     textAlign: TextAlign.center,
//                     style: TextStylesManager.regular10.copyWith(
//                       color: Colors.blue,
//                     ),
//                   ),
//                 ),
//               ),
//             verticalSpace20,

//             /// Description Card
//             Container(
//               width: double.infinity,
//               padding: const EdgeInsets.all(20),
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.circular(24),
//               ),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     "What’s on this screen",
//                     style: TextStylesManager.regular14,
//                   ),
//                   verticalSpace12,
//                   Text(description, style: TextStylesManager.regular18),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scaner/core/theme/colors.dart';
import 'package:scaner/core/theme/text_styles.dart';
import 'package:scaner/core/utils/constants/spacing.dart';
import 'package:scaner/core/utils/cubits/theme/theme_cubit.dart';
import 'package:scaner/core/utils/extensions/context_extension.dart';
import 'package:url_launcher/url_launcher.dart';

class ScannerResultScreen extends StatelessWidget {
  final String appName;
  final String description;
  final File imageFile;
  final String link;
  const ScannerResultScreen({
    super.key,
    required this.appName,
    required this.description,
    required this.imageFile,
    required this.link,
  });
  Uri? _prepareUri(String link) {
    if (link.isEmpty) return null;

    final fixedLink = link.startsWith('http://') || link.startsWith('https://')
        ? link
        : 'https://$link';

    return Uri.tryParse(fixedLink);
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeCubit, ThemeStates>(
      builder: (context, state) {
        return Scaffold(
          backgroundColor: ColorsManager.backgroundColor,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            title: Text(
              "Scan Result",
              style: TextStyle(color: ColorsManager.textColor),
            ),
            leading: IconButton(
              icon: Icon(
                Icons.arrow_back_ios_new,
                color: ColorsManager.iconColor,
              ),
              onPressed: () => context.pop,
            ),
            iconTheme: IconThemeData(color: ColorsManager.iconColor),
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                /// App Info Card
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: ColorsManager.cardColor,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.05),
                        blurRadius: 20,
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Image.file(
                          imageFile,
                          height: 120,
                          width: 120,
                          fit: BoxFit.cover,
                        ),
                      ),
                      verticalSpace12,
                      Text(
                        appName,
                        style: TextStylesManager.bold22.copyWith(
                          color: ColorsManager.textColor,
                        ),
                      ),
                      verticalSpace6,
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFF4B5EFC).withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          "Detected by AI",
                          style: TextStylesManager.regular12.copyWith(
                            color: ColorsManager.primaryBlue,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                verticalSpace20,

                if (link.isNotEmpty)
                  GestureDetector(
                    onTap: () async {
                      final uri = _prepareUri(link);

                      if (uri == null) {
                        debugPrint("❌ Invalid URL");
                        return;
                      }

                      if (await canLaunchUrl(uri)) {
                        await launchUrl(
                          uri,
                          mode: LaunchMode.externalApplication,
                        );
                      } else {
                        debugPrint("❌ Cannot open URL: $uri");
                        if (!context.mounted) return;
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Cannot open URL')),
                        );
                      }
                    },
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      margin: const EdgeInsets.only(top: 16),
                      decoration: BoxDecoration(
                        color: Colors.blue.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Text(
                        link,
                        textAlign: TextAlign.center,
                        style: TextStylesManager.regular10.copyWith(
                          color: Colors.blue,
                        ),
                      ),
                    ),
                  ),
                verticalSpace20,

                /// Description Card
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: ColorsManager.cardColor,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "What’s on this screen",
                        style: TextStylesManager.regular14.copyWith(
                          color: ColorsManager.textSecondaryColor,
                        ),
                      ),
                      verticalSpace12,
                      Text(
                        description,
                        style: TextStylesManager.regular18.copyWith(
                          color: ColorsManager.textColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
