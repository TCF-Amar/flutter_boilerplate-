// lib/features/home/presentation/widgets/home_card_widget.dart
import 'package:flutter/material.dart';
import '../../../../core/widgets/app_container.dart';
import '../../../../core/widgets/app_text.dart';
import '../../domain/entities/home_entity.dart';

class HomeCardWidget extends StatelessWidget {
  final HomeEntity entity;

  const HomeCardWidget({
    required this.entity,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return AppContainer(
      padding: const EdgeInsets.all(16),
      onTap: () {
        // Can route to detail page
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (entity.imageUrl != null) ...[
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                entity.imageUrl!,
                height: 150,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return const SizedBox.shrink();
                },
              ),
            ),
            const SizedBox(height: 12),
          ],
          AppText.heading(
            entity.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 6),
          AppText(
            entity.description,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              AppText.caption(
                entity.createdAt.toLocal().toString().split(' ')[0],
              ),
              if (entity.tags.isNotEmpty)
                AppText.label(
                  entity.tags.join(', '),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
