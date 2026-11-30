import 'package:flutter/material.dart';
import 'package:flash_card_app/core/theme/app_theme.dart';
import 'package:flash_card_app/shared/models/compare_term_model.dart';
import 'package:flash_card_app/shared/models/flashcard_model.dart';

/// Compact preview of a comparison card, used inside the flashcard list.
///
/// Shows a few word chips plus the one-line rule, so a comparison card is
/// recognisable without opening it.
class ComparePreview extends StatelessWidget {
  const ComparePreview({
    super.key,
    required this.flashcard,
    this.maxTerms = 3,
  });

  final FlashcardModel flashcard;
  final int maxTerms;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final terms = flashcard.compareTerms;
    final shown = terms.take(maxTerms).toList();
    final hiddenCount = terms.length - shown.length;
    final rule = (flashcard.compareRule ?? '').trim();

    return Container(
      margin: const EdgeInsets.all(12),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: theme.colorScheme.primary.withOpacity(0.2),
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (terms.isEmpty)
            Text(
              'Chưa có từ nào',
              style: TextStyle(fontSize: 12, color: Colors.grey.shade500),
            )
          else
            Wrap(
              spacing: 6,
              runSpacing: 6,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                for (final term in shown) _TermChip(term: term),
                if (hiddenCount > 0)
                  Text(
                    '+$hiddenCount',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: Colors.grey.shade500,
                    ),
                  ),
              ],
            ),
          if (rule.isNotEmpty) ...[
            const SizedBox(height: 8),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.bolt, size: 14, color: AppTheme.orangeLight),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    rule,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 11,
                      height: 1.3,
                      color: Color(0xFF334155),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _TermChip extends StatelessWidget {
  const _TermChip({required this.term});

  final CompareTerm term;

  @override
  Widget build(BuildContext context) {
    final word = term.word;
    final reading = term.reading;
    final colorIndex = term.colorIndex;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: AppTheme.getCardColor(colorIndex),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.baseline,
        textBaseline: TextBaseline.alphabetic,
        children: [
          Text(
            word,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1E293B),
            ),
          ),
          if (reading.isNotEmpty) ...[
            const SizedBox(width: 4),
            Text(
              reading,
              style: TextStyle(fontSize: 10, color: Colors.grey.shade600),
            ),
          ],
        ],
      ),
    );
  }
}
