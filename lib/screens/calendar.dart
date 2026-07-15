import 'package:flutter/material.dart';

class Calendar extends StatelessWidget {
  const Calendar({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 5,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (int i = 0; i < 5; i++)
          Expanded(
            child: Row(
              spacing: 5,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (int j = 0; j < 7; j++)
                  Expanded(
                    child: CalendarTile(text: (i * 7 + j).toString()),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}

class CalendarTile extends StatelessWidget {
  const CalendarTile({super.key, this.text = 'Event'});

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
        child: Text(
          text
        ),
      ),
    );
  }
}
