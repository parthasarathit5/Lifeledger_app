import 'package:flutter/material.dart';

class SummaryScreen extends StatelessWidget {

  final double income = 50000;

  final double expenses = 32000;

  final int habits = 24;

  final int productivity = 72;

  @override
  Widget build(BuildContext context) {

    final savings =
        income - expenses;

    return Scaffold(

      backgroundColor:
          Colors.black,

      appBar: AppBar(

        backgroundColor:
            Colors.black,

        title: Text(
          "Smart Summary",
        ),
      ),

      body: Padding(

        padding:
            EdgeInsets.all(20),

        child: Column(

          crossAxisAlignment:
              CrossAxisAlignment.start,

          children: [

            buildCard(

              "Monthly Savings",

              "₹$savings",
            ),

            buildCard(

              "Expense Ratio",

              "${(expenses/income*100).toStringAsFixed(1)}%",
            ),

            buildCard(

              "Habit Completion",

              "$habits habits completed",
            ),

            buildCard(

              "Productivity Score",

              "$productivity%",
            ),

            SizedBox(height: 20),

            Text(

              "Insights",

              style: TextStyle(

                color: Colors.white,

                fontSize: 22,

                fontWeight:
                    FontWeight.bold,
              ),
            ),

            SizedBox(height: 10),

            insight(
              "Savings improved this month 🔥"
            ),

            insight(
              "Entertainment expenses increased"
            ),

            insight(
              "Productivity consistency improving"
            ),

            insight(
              "Goal completion rate strong"
            ),
          ],
        ),
      ),
    );
  }

  Widget buildCard(
      String title,
      String value,
  ) {

    return Card(

      color:
          Colors.grey.shade900,

      child: ListTile(

        title: Text(

          title,

          style: TextStyle(
            color: Colors.white,
          ),
        ),

        trailing: Text(

          value,

          style: TextStyle(

            color: Colors.green,

            fontWeight:
                FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget insight(String text) {

    return Padding(

      padding:
          EdgeInsets.symmetric(vertical: 6),

      child: Text(

        "• $text",

        style: TextStyle(

          color: Colors.white70,

          fontSize: 16,
        ),
      ),
    );
  }
}