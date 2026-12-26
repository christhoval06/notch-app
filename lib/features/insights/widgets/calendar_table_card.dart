import 'package:material_ui/material_ui.dart';
import 'package:notch_app/data/models/encounter.dart';
import 'package:notch_app/features/insights/widgets/calendar_month_header.dart';
import 'package:table_calendar/table_calendar.dart';

class CalendarTableCard extends StatefulWidget {
  const CalendarTableCard({
    super.key,
    required this.localeCode,
    required this.focusedDay,
    required this.selectedDay,
    required this.calendarFormat,
    required this.eventLoader,
    required this.onDaySelected,
    required this.onFormatChanged,
    required this.onPageChanged,
  });

  final String localeCode;
  final DateTime focusedDay;
  final DateTime selectedDay;
  final CalendarFormat calendarFormat;
  final List<Encounter> Function(DateTime day) eventLoader;
  final void Function(DateTime selectedDay, DateTime focusedDay) onDaySelected;
  final void Function(CalendarFormat format) onFormatChanged;
  final void Function(DateTime focusedDay) onPageChanged;

  @override
  State<CalendarTableCard> createState() => _CalendarTableCardState();
}

class _CalendarTableCardState extends State<CalendarTableCard> {
  static const _pageDuration = Duration(milliseconds: 300);
  PageController? _pages;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(20),
      ),
      child: TableCalendar<Encounter>(
        locale: widget.localeCode,
        firstDay: DateTime.utc(2020, 1, 1),
        lastDay: DateTime.utc(2030, 12, 31),
        focusedDay: widget.focusedDay,
        calendarFormat: widget.calendarFormat,
        selectedDayPredicate: (day) => isSameDay(widget.selectedDay, day),
        calendarStyle: CalendarStyle(
          defaultTextStyle: TextStyle(color: scheme.onSurface),
          weekendTextStyle: TextStyle(color: scheme.onSurfaceVariant),
          todayDecoration: BoxDecoration(
            color: scheme.secondaryContainer,
            shape: BoxShape.circle,
          ),
          selectedDecoration: BoxDecoration(
            color: scheme.primary,
            shape: BoxShape.circle,
          ),
          markerDecoration: BoxDecoration(
            color: scheme.tertiary,
            shape: BoxShape.circle,
          ),
        ),
        headerStyle: const HeaderStyle(
          formatButtonVisible: false,
          leftChevronVisible: false,
          rightChevronVisible: false,
        ),
        calendarBuilders: CalendarBuilders(
          headerTitleBuilder: (context, month) => CalendarMonthHeader(
            month: month,
            localeCode: widget.localeCode,
            onPrevious: () => _pages?.previousPage(
              duration: _pageDuration,
              curve: Curves.easeOut,
            ),
            onNext: () => _pages?.nextPage(
              duration: _pageDuration,
              curve: Curves.easeOut,
            ),
          ),
        ),
        onCalendarCreated: (controller) => _pages = controller,
        eventLoader: widget.eventLoader,
        onDaySelected: widget.onDaySelected,
        onFormatChanged: widget.onFormatChanged,
        onPageChanged: widget.onPageChanged,
      ),
    );
  }
}
