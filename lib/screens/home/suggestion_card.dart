import 'package:flutter/material.dart';
import '../../models/suggestion.dart';
import '../../theme/wellness_theme.dart';

class SuggestionCard extends StatelessWidget {
  final Suggestion suggestion;
  final VoidCallback onCompleted;
  final VoidCallback onSkipped;

  const SuggestionCard({
    super.key,
    required this.suggestion,
    required this.onCompleted,
    required this.onSkipped,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: WellnessColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: WellnessColors.accent, width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: WellnessColors.accent,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  _getCategoryEmoji(suggestion.category),
                  style: const TextStyle(fontSize: 24),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      suggestion.title,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(
                          Icons.timer,
                          size: 14,
                          color: WellnessColors.textSecondary,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '${suggestion.duration.inMinutes} min',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            suggestion.description,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: onSkipped,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: WellnessColors.textSecondary,
                    side: const BorderSide(color: WellnessColors.textSecondary),
                  ),
                  child: const Text('Skip'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  onPressed: onCompleted,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: WellnessColors.primary,
                  ),
                  child: Text(
                    'Done',
                    style: Theme.of(
                      context,
                    ).textTheme.labelLarge?.copyWith(color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _getCategoryEmoji(SuggestionCategory category) {
    switch (category) {
      case SuggestionCategory.movement:
        return '🚶';
      case SuggestionCategory.hydration:
        return '💧';
      case SuggestionCategory.breathing:
        return '🌬️';
      case SuggestionCategory.posture:
        return '🧘';
      case SuggestionCategory.rest:
        return '😴';
      case SuggestionCategory.reflection:
        return '🧠';
    }
  }
}
