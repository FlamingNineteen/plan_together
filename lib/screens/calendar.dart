// Dart

// Packages
import 'package:flutter/material.dart';

// Local

// TODO: update calendar based on selected month

/// Creates a widget displaying a calendar month as a grid of days. Each day can have multiple events that are listed in a corresponding tile.
class CalendarMonthView extends StatelessWidget {
  const CalendarMonthView({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        spacing: 5,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _MonthSpecifier(),
          for (int i = 0; i < 5; i++)
            Expanded(
              child: Row(
                spacing: 5,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  for (int j = 0; j < 7; j++)
                    Expanded(
                      child: _CalendarMonthTile(text: (i * 7 + j).toString()),
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

/// Creates a widget representing a day in a month.
class _CalendarMonthTile extends StatelessWidget {
  const _CalendarMonthTile({this.text = 'Event'});

  final String text;

  @override
  Widget build(BuildContext context) {
    // TODO: show event information
    return SizedBox.expand(
      child: DecoratedBox(
        decoration: BoxDecoration(
          border: Border.all(
            width: 2.0,
            color: Colors.grey.shade600,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(2.0),
          child: Text(
            text
          ),
        ),
      ),
    );
  }
}

/// Creates a widget in which a month can be selected.
class _MonthSpecifier extends StatefulWidget {
  const _MonthSpecifier();

  @override
  State<_MonthSpecifier> createState() => _MonthSpecifierState();
}

/// Creates the state for a `_MonthSpecifier` widget.
/// 
/// The state keeps track of the `month` and `year` displayed by the calendar.
class _MonthSpecifierState extends State<_MonthSpecifier> {
  int month = DateTime.now().month;
  int year  = DateTime.now().year;

  @override build(BuildContext context) {
    return Row(
      spacing: 8.0,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        TextButton(
          onPressed: () {
            setState(
              () {
                if (month > 1) {
                  month--;
                }
                else {
                  month = DateTime.december;
                  year--;
                }
              }
            );
          },
          child: Icon(
            Icons.arrow_back,
          ),
        ),
        Text(
          '${['JAN', 'FEB', 'MAR', 'APR', 'MAY', 'JUN', 'JUL', 'AUG', 'SEP', 'OCT', 'NOV', 'DEC'][month - 1]}${year == DateTime.now().year? '' : ' $year'}',
          style: Theme.of(
            context,
          ).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        TextButton(
          onPressed: () {
            setState(
              () {
                if (month < 12) {
                  month++;
                }
                else {
                  month = DateTime.january;
                  year++;
                }
              }
            );
          },
          child: Icon(
            Icons.arrow_forward,
          ),
        ),
      ],
    );
  }
}
