// Dart

// Packages
import 'package:flutter/material.dart';

// Local

// TODO: update calendar based on selected month

/// Creates a widget displaying a calendar month as a grid of days. Each day can have multiple events that are listed in a corresponding tile.
class CalendarMonthView extends StatefulWidget {
  const CalendarMonthView({super.key});

  @override
  State<CalendarMonthView> createState() => _CalendarMonthViewState();
}

class _CalendarMonthViewState extends State<CalendarMonthView> {
  int month    = DateTime.now().month;
  int year     = DateTime.now().year;
  int firstDay = DateTime(DateTime.now().year, DateTime.now().month).weekday % 7 - 1;
  int monthLen = DateTime(DateTime.now().year, DateTime.now().month + 1).subtract(Duration(days: 1)).day;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        spacing: 5,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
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
                      firstDay = DateTime(year, month).weekday % 7 - 1;
                      monthLen = DateTime(year, month + 1).subtract(Duration(days: 1)).day;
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
                      firstDay = DateTime(year, month).weekday % 7 - 1;
                      monthLen = DateTime(year, month + 1).subtract(Duration(days: 1)).day;
                    }
                  );
                },
                child: Icon(
                  Icons.arrow_forward,
                ),
              ),
            ],
          ),
          Row(
            spacing: 5.0,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              for (String i in ['SUN', 'MON', 'TUE', 'WED', 'THU', 'FRI', 'SAT',])
                Expanded(
                  child: Center(
                    child: Text(i),
                  ),
                ),
            ],
          ),
          for (int i = 0; i < (monthLen + firstDay + 1) / 7; i++)
            Expanded(
              child: Row(
                spacing: 5.0,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  for (int j = 0; j < 7; j++)
                    Expanded(
                      child: _CalendarMonthTile(dayNum: (i * 7 + j - firstDay), monthLen: monthLen,),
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
  const _CalendarMonthTile({required this.monthLen, this.dayNum = 0});

  final int dayNum;
  final int monthLen;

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
            dayNum > 0 && dayNum <= monthLen ? dayNum.toString() : '', 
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
