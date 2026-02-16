import 'dart:io';
import 'package:flutter/material.dart';
import 'package:scaner/core/theme/colors.dart';

class HistoryTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final String? imagePath;
  final VoidCallback? onTap;
  final VoidCallback? onDelete;

  const HistoryTile({
    super.key,
    required this.title,
    required this.subtitle,
    this.imagePath,
    this.onTap,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: ColorsManager.cardColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: ColorsManager.primaryBlue.withValues(alpha: 0.3),
          width: 1,
        ),
      ),
      child: ListTile(
        onTap: onTap,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: ColorsManager.primaryBlue.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: imagePath != null && File(imagePath!).existsSync()
                ? Image.file(
                    File(imagePath!),
                    width: 50,
                    height: 50,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => const Icon(
                      Icons.image,
                      color: ColorsManager.primaryBlue,
                    ),
                  )
                : const Icon(
                    Icons.document_scanner,
                    color: ColorsManager.primaryBlue,
                    size: 30,
                  ),
          ),
        ),
        title: Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: ColorsManager.textColor,
            fontSize: 16,
          ),
        ),
        subtitle: Text(
          subtitle,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: ColorsManager.textSecondaryColor,
            fontSize: 14,
          ),
        ),
        trailing: IconButton(
          icon: const Icon(Icons.delete_outline, color: ColorsManager.error),
          onPressed: onDelete ?? () {},
        ),
      ),
    );
  }
}
