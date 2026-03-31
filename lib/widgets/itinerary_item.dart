import 'package:flutter/material.dart';
import '../models/index.dart';
import '../utils/app_theme.dart';
import '../utils/helpers.dart';
import '../utils/constants.dart';

class ItineraryItemWidget extends StatelessWidget {
  final ItineraryItem item;
  final VoidCallback onTap;
  final VoidCallback onToggleComplete;
  final VoidCallback? onDelete;

  const ItineraryItemWidget({
    Key? key,
    required this.item,
    required this.onTap,
    required this.onToggleComplete,
    this.onDelete,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.md),
        margin: const EdgeInsets.only(bottom: AppSpacing.md),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppRadius.md),
          border: Border.all(
            color: item.isCompleted ? AppColors.success : AppColors.surfaceVariant,
            width: item.isCompleted ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Checkbox(
              value: item.isCompleted,
              onChanged: (_) => onToggleComplete(),
              fillColor: MaterialStateProperty.all(
                item.isCompleted ? AppColors.success : AppColors.surfaceVariant,
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.title,
                    style: TextStyle(
                      fontSize: AppFontSize.md,
                      fontWeight: FontWeight.w600,
                      color: AppColors.text,
                      decoration: item.isCompleted ? TextDecoration.lineThrough : null,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Text(
                        getItineraryTypeIcon(item.type),
                        style: const TextStyle(fontSize: 16),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        item.type,
                        style: const TextStyle(
                          fontSize: AppFontSize.xs,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Text(
                        DateTimeUtils.formatTime(item.dateTime),
                        style: const TextStyle(
                          fontSize: AppFontSize.xs,
                          color: AppColors.textTertiary,
                        ),
                      ),
                    ],
                  ),
                  if (item.location.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Text(
                      item.location,
                      style: const TextStyle(
                        fontSize: AppFontSize.xs,
                        color: AppColors.textSecondary,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ],
              ),
            ),
            if (onDelete != null) ...[
              IconButton(
                icon: const Icon(Icons.close),
                onPressed: onDelete,
                color: AppColors.error,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
