import 'package:flutter/material.dart';
import 'pages/home_page.dart';
import 'pages/calculator_page.dart';
import 'pages/portfolio_page.dart';
import 'pages/prayer_page.dart';

void main() => runApp(MyApp());

class MyApp extends StatefulWidget {
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int index = 0;

  final pages = [
    HomePage(),
    CalculatorPage(),
    PortfolioPage(),
    PrayerPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: pages[index],
        bottomNavigationBar: Container(
          padding: EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [BoxShadow(blurRadius: 10, color: Colors.black12)],
          ),
          child: BottomNavigationBar(
            currentIndex: index,
            selectedItemColor: Color(0xFF1565C0),
            unselectedItemColor: Colors.grey,
            onTap: (i) => setState(() => index = i),
            items: [
              BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
              BottomNavigationBarItem(icon: Icon(Icons.calculate), label: "Calculator"),
              BottomNavigationBarItem(icon: Icon(Icons.pie_chart_outline), label: "Portfolio"),
              BottomNavigationBarItem(icon: Icon(Icons.access_time), label: "Prayer"),
            ],
          ),
        ),
      ),
    );
  }
}