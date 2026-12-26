import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

/// Month title and arrows for the calendar.
///
/// Replaces table_calendar's own arrows, whose ink effects need an ancestor
/// from the deprecated `package:flutter/material.dart` on Android.
class CalendarMonthHeader extends StatelessWidget {
  const CalendarMonthHeader({
    super.key,
    required this.month,
    required this.localeCode,
    required this.onPrevious,
    required this.onNext,
  });

  final DateTime month;
  final String localeCode;
  final VoidCallback onPrevious;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.onSurface;
    final labels = MaterialLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Row(
        children: [
          IconButton(
            onPressed: onPrevious,
            tooltip: labels.previousMonthTooltip,
            icon: Icon(Icons.chevron_left, color: color),
          ),
          Expanded(
            child: Text(
              DateFormat.yMMMM(localeCode).format(month),
              textAlign: TextAlign.center,
              style: TextStyle(color: color, fontSize: 18),
            ),
          ),
          IconButton(
            onPressed: onNext,
            tooltip: labels.nextMonthTooltip,
            icon: Icon(Icons.chevron_right, color: color),
          ),
        ],
      ),
    );
  }
}
