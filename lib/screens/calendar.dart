// Dart

// Packages
import 'package:flutter/material.dart';

// Local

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
        spacing: 0.0,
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
            spacing: 0.0,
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
                spacing: 0.0,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  for (int j = 0; j < 7; j++)
                    Expanded(
                      child: _CalendarMonthTile(DateTime(year, month, (i * 7 + j - firstDay)), month, year, monthLen,),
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
  const _CalendarMonthTile(this.date, this.superMonth, this.superYear, this.monthLen);

  final DateTime date;
  final int monthLen;
  final int superYear;
  final int superMonth;

  @override
  Widget build(BuildContext context) {
    // TODO: show event information
    return SizedBox.expand(
      child: DecoratedBox(
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(
              width: 2.0,
              color: Colors.grey.shade300,
            ),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(2.0),
          child: Container(
            decoration: date == DateTime(
                DateTime.now().year,
                DateTime.now().month,
                DateTime.now().day,
              ) ? BoxDecoration(
              border: BoxBorder.all(
                width: 2.0,
                color: Colors.grey.shade500,
              ),
            ) : null,
            child: Column(
              children: [
                Text(
                  date.day.toString(),
                  style: date.month != superMonth || date.year != superYear ? TextStyle(
                    color: Colors.grey.shade400,
                  ) : null,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
