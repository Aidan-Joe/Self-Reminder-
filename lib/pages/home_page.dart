import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            // 🔹 HEADER
            Row(
  children: [
    Icon(Icons.menu, color: Color(0xFF003D91)),

    SizedBox(width: 10),

    Text(
      "The Digital Atelier",
      style: TextStyle(
        color: Color(0xFF003D91),
        fontWeight: FontWeight.bold,
      ),
    ),

    Spacer(),

    CircleAvatar(
      radius: 18,
      backgroundImage: NetworkImage("https://i.pravatar.cc/100"),
    )
  ],
),


            const SizedBox(height: 20),

            // 🔥 PROFILE AIDAN JOE
            Row(
              children: [
                Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Image.network(
                        "https://i.pravatar.cc/400?img=12", // Foto profil utama
                        width: 120,
                        height: 120,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Positioned(
                      bottom: 5,
                      right: 5,
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: const BoxDecoration(
                          color: Color(0xFF006876),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.verified, // Icon Verified sesuai desain
                          color: Colors.white,
                          size: 14,
                        ),
                      ),
                    )
                  ],
                ),
                const SizedBox(width: 15),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: const Color(0xFFD9E2FF),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Text(
                        "TI STUDENT", // Sesuai status mahasiswa TI
                        style: TextStyle(
                          color: Color(0xFF003D91),
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      "Aidan Joe", // Nama user
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF191C1E),
                      ),
                    ),
                  ],
                )
              ],
            ),

            const SizedBox(height: 20),

            // 🔹 QUOTES
            Container(
              padding: const EdgeInsets.only(left: 12),
              decoration: const BoxDecoration(
                border: Border(
                  left: BorderSide(color: Color(0xFF006876), width: 3),
                ),
              ),
              child: Text(
                "Architecting digital experiences at the intersection of aesthetic precision and functional clarity.",
                style: TextStyle(color: Colors.grey[700], height: 1.5),
              ),
            ),

            const SizedBox(height: 25),

            // 🔵 HERO CARD (AFFIRMATION)
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF1E4FA3),
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(
                    color: Colors.blue.withOpacity(0.3),
                    blurRadius: 15,
                  )
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: Colors.white24,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      "DAILY AFFIRMATION",
                      style: TextStyle(color: Colors.white, fontSize: 10),
                    ),
                  ),
                  const SizedBox(height: 15),
                  const Text(
                    '"Today is a gift, that is why it is called the present."',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Row(
                        children: [
                          CircleAvatar(radius: 12, backgroundColor: Colors.white30),
                          SizedBox(width: 4),
                          CircleAvatar(radius: 12, backgroundColor: Colors.white30),
                        ],
                      ),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(backgroundColor: Colors.white),
                        onPressed: () {},
                        child: const Text("Share", style: TextStyle(color: Color(0xFF1E4FA3))),
                      )
                    ],
                  )
                ],
              ),
            ),

            const SizedBox(height: 20),
            SizedBox(height: 20),

Container(
  padding: EdgeInsets.all(20),
  decoration: BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(20),
    boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 8)],
  ),
  child: Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Your BMI", style: TextStyle(color: Colors.grey)),
          SizedBox(height: 5),
          Text("22.8",
              style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF003D91))),
          Text("Normal Range",
              style: TextStyle(fontSize: 12, color: Colors.teal)),
        ],
      ),
      Icon(Icons.monitor_weight, color: Colors.blue)
    ],
  ),
),

SizedBox(height: 15),

Container(
  padding: EdgeInsets.all(20),
  decoration: BoxDecoration(
    gradient: LinearGradient(
      colors: [Color(0xFF003D91), Color(0xFF2455AF)],
    ),
    borderRadius: BorderRadius.circular(20),
  ),
  child: Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Next Prayer",
              style: TextStyle(color: Colors.white70)),
          SizedBox(height: 5),
          Text("Dzuhur - 12:01",
              style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 18)),
        ],
      ),
      Icon(Icons.access_time, color: Colors.white)
    ],
  ),
),
SizedBox(height: 20),

            // 🔹 STREAK CARD
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 5)],
                border: const Border(left: BorderSide(color: Colors.teal, width: 4)),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Streak Status", style: TextStyle(color: Colors.grey)),
                      Text("12 Days", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                      Text("Consistency is key", style: TextStyle(fontSize: 12, color: Colors.teal)),
                    ],
                  ),
                  Icon(Icons.local_fire_department, color: Colors.orange, size: 30)
                ],
              ),
            ),

            const SizedBox(height: 25),

            // 🔹 TODAY'S FOCUS
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Today's Focus",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Text("View All", style: TextStyle(color: Colors.blue)),
              ],
            ),

            const SizedBox(height: 15),

            buildItem("Morning Vitamins", "08:00 AM"),
            buildItem("Hydration Break", "10:30 AM"),
            buildItem("Deep Breathing", "02:00 PM"),
          ],
        ),
      ),
    );
  }

  // Fungsi helper diletakkan di luar fungsi build agar rapi
  Widget buildItem(String title, String time) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 3)],
      ),
      child: Row(
        children: [
          const Icon(Icons.circle, color: Colors.blue, size: 12),
          const SizedBox(width: 15),
          Expanded(child: Text(title, style: const TextStyle(fontWeight: FontWeight.w500))),
          Text(time, style: const TextStyle(color: Colors.grey, fontSize: 12)),
        ],
      ),
    );
  }
}