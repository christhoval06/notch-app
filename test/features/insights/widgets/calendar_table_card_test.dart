import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notch_app/core/theme/app_theme.dart';
import 'package:notch_app/features/insights/widgets/calendar_table_card.dart';
import 'package:table_calendar/table_calendar.dart';

void main() {
  setUpAll(initializeDateFormatting);

  testWidgets(
    'month arrows change the visible month',
    (tester) async {
      final pages = <DateTime>[];
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.dark(),
          home: Scaffold(
            body: CalendarTableCard(
              localeCode: 'en',
              focusedDay: DateTime.utc(2026, 5, 15),
              selectedDay: DateTime.utc(2026, 5, 15),
              calendarFormat: CalendarFormat.month,
              eventLoader: (_) => const [],
              onDaySelected: (_, _) {},
              onFormatChanged: (_) {},
              onPageChanged: pages.add,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('May 2026'), findsOneWidget);

      await tester.tap(find.byIcon(Icons.chevron_right));
      await tester.pumpAndSettle();
      expect(find.text('June 2026'), findsOneWidget);
      expect(pages.last.month, 6);

      await tester.tap(find.byIcon(Icons.chevron_left));
      await tester.pumpAndSettle();
      expect(find.text('May 2026'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
    variant: const TargetPlatformVariant({
      TargetPlatform.android,
      TargetPlatform.iOS,
    }),
  );
}
