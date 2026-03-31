import 'package:flutter/material.dart';

class CalculatorPage extends StatefulWidget {
  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  final height = TextEditingController();
  final weight = TextEditingController();

  double? bmi;
  double? ideal;

  void calculate() {
    double h = double.parse(height.text);
    double w = double.parse(weight.text);

    bmi = w / ((h / 100) * (h / 100));
    ideal = (h - 100) - ((h - 100) * 0.1);

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF7F9FB),

      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.all(20),
          children: [

            // 🔹 HEADER
            Row(
  children: [
    Icon(Icons.menu, color: Color(0xFF003D91)),

    SizedBox(width: 10),

    Text(
      "Calculator BMI",
      style: TextStyle(
        fontWeight: FontWeight.bold,
        fontSize: 16,
        color: Color(0xFF003D91),
      ),
    ),

    Spacer(),

    CircleAvatar(
      radius: 18,
      backgroundImage: NetworkImage("https://i.pravatar.cc/100"),
    )
  ],
),
            SizedBox(height: 30),

            // 🔹 TITLE
            Text(
              "Kalkulator Berat\nBadan Ideal",
              style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF003D91)),
            ),

            SizedBox(height: 10),

            Text(
              "Pantau kesehatan tubuh Anda dengan parameter medis yang akurat.",
              style: TextStyle(color: Colors.teal[700]),
            ),

            SizedBox(height: 30),

            // 🔹 INPUT HEIGHT
            buildInput("Tinggi Badan (cm)", height, "cm"),

            SizedBox(height: 20),

            // 🔹 INPUT WEIGHT
            buildInput("Berat Badan (kg)", weight, "kg"),

            SizedBox(height: 25),

            // 🔵 BUTTON
            GestureDetector(
              onTap: calculate,
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 18),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF003D91), Color(0xFF2455AF)],
                  ),
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                        color: Colors.blue.withOpacity(0.2),
                        blurRadius: 10)
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.calculate, color: Colors.white),
                    SizedBox(width: 10),
                    Text("Hitung Sekarang",
                        style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold))
                  ],
                ),
              ),
            ),

            SizedBox(height: 30),

            // 🔹 RESULT TITLE
            Row(
              children: [
                Container(width: 30, height: 2, color: Colors.teal),
                SizedBox(width: 10),
                Text("HASIL ANALISIS TUBUH",
                    style: TextStyle(
                        fontSize: 12,
                        letterSpacing: 2,
                        color: Colors.teal)),
              ],
            ),

            SizedBox(height: 15),

            if (bmi != null) ...[

              // 💙 BMI CARD
              Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Indeks Masa Tubuh (BMI)",
                        style: TextStyle(color: Colors.grey)),
                    SizedBox(height: 10),
                    Row(
                      children: [
                        Text(
                          bmi!.toStringAsFixed(1),
                          style: TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF003D91)),
                        ),
                        SizedBox(width: 10),
                        Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.teal.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text("NORMAL",
                              style: TextStyle(
                                  fontSize: 10,
                                  color: Colors.teal)),
                        )
                      ],
                    ),
                    SizedBox(height: 10),
                    Text(
                      "BMI Anda berada dalam rentang sehat sesuai standar global.",
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    )
                  ],
                ),
              ),

              SizedBox(height: 15),

              // 💙 IDEAL WEIGHT CARD
              Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Berat Badan Ideal",
                        style: TextStyle(color: Colors.grey)),
                    SizedBox(height: 10),
                    Row(
                      children: [
                        Text(
                          ideal!.toStringAsFixed(1),
                          style: TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                              color: Colors.teal),
                        ),
                        SizedBox(width: 5),
                        Text("kg")
                      ],
                    ),
                    SizedBox(height: 10),
                    Text(
                      "Formula Broca: (Tinggi - 100) - 10%",
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    )
                  ],
                ),
              ),

              SizedBox(height: 20),

              // 💙 HEALTH CARD
              Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.blueGrey[100],
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Column(
                  children: [
                    Image.network(
                        "https://picsum.photos/200",
                        height: 100),
                    SizedBox(height: 10),
                    Text("Catatan Kurator Wellness",
                        style: TextStyle(
                            fontWeight: FontWeight.bold)),
                    SizedBox(height: 5),
                    Text(
                      "Berat badan ideal bukan sekadar angka, melainkan keseimbangan hidup.",
                      textAlign: TextAlign.center,
                    )
                  ],
                ),
              )
            ]
          ],
        ),
      ),
    );
  }

  Widget buildInput(String label, TextEditingController controller, String unit) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label),
        SizedBox(height: 5),
        Stack(
          children: [
            TextField(
              controller: controller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: "Contoh: 175",
                filled: true,
                fillColor: Color(0xFFECEFF1),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            Positioned(
              right: 15,
              top: 15,
              child: Text(unit, style: TextStyle(color: Colors.grey)),
            )
          ],
        )
      ],
    );
  }
}