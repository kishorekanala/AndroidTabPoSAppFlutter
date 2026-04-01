import 'package:flutter/material.dart';
import '../theme/pos_theme.dart';

/// Event log panel — mirrors the ScrollView+TextView at bottom-right of Android layout.
class EventLog extends StatelessWidget {
  final List<String> entries;
  final ScrollController scrollController;

  const EventLog({
    super.key,
    required this.entries,
    required this.scrollController,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: PosColors.logBg,
        borderRadius: BorderRadius.circular(4),
      ),
      child: entries.isEmpty
          ? const Text(
              '— Event log —',
              style: TextStyle(
                fontSize: PosDimens.logText,
                fontFamily: 'monospace',
                color: PosColors.textSecondary,
                height: 1.4,
              ),
            )
          : ListView.builder(
              controller: scrollController,
              itemCount: entries.length,
              itemBuilder: (context, index) {
                return Text(
                  entries[index],
                  style: const TextStyle(
                    fontSize: PosDimens.logText,
                    fontFamily: 'monospace',
                    color: PosColors.textSecondary,
                    height: 1.4,
                  ),
                );
              },
            ),
    );
  }
}
