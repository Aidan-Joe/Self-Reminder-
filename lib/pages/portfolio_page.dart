import 'package:flutter/material.dart';

class PortfolioPage extends StatelessWidget {
  final List<Map<String, String>> data = [
    {
      "title": "Lumina Analytics",
      "desc": "Real-time data orchestration platform...",
      "img": "https://picsum.photos/500/300?1",
    },
    {
      "title": "Aeon Mobile",
      "desc":
          "A minimalist wellness tracker focusing on cognitive load management and digital minimalism.",
      "img": "https://picsum.photos/500/300?2",
    },
    {
      "title": "Tactile Hub",
      "desc":
          "IoT bridge connecting heritage analog devices to modern smart home ecosystems.",
      "img": "https://picsum.photos/500/300?3",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF5F7FA),

      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.all(20),
          children: [

            // 🔹 HEADER
           Row(
  children: [
    Icon(Icons.menu, color: Color(0xFF003D91)),

    SizedBox(width: 12),

    Text(
      "Portfolio",
      style: TextStyle(
        fontWeight: FontWeight.bold,
        fontSize: 18,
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

            SizedBox(height: 25),

           

            SizedBox(height: 10),

            // 🔹 DESCRIPTION (WITH LEFT BORDER)
            Container(
              padding: EdgeInsets.only(left: 12),
              decoration: BoxDecoration(
                border: Border(
                  left: BorderSide(color: Colors.blue, width: 3),
                ),
              ),
              child: Text(
                "A curated selection of architectural digital experiences and bespoke technical solutions crafted at the Atelier.",
                style: TextStyle(color: Colors.grey[700]),
              ),
            ),

            SizedBox(height: 25),

            // 🔹 LIST CARD
            ...data.map((item) => buildCard(item)).toList(),
          ],
        ),
      ),
    );
  }

  // 🔥 CARD DESIGN (INI KUNCI MIRIP)
 Widget buildCard(Map<String, String> item) {
  return Container(
    margin: EdgeInsets.only(bottom: 20),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      boxShadow: [
        BoxShadow(color: Colors.black12, blurRadius: 10),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        // 🔹 IMAGE
        ClipRRect(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          child: Image.network(
            item['img']!,
            height: 200,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
        ),

        Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // 🔹 TITLE
              Text(
                item['title']!,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 10),

              // 🔹 DESCRIPTION
              Text(
                item['desc']!,
                style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: 13,
                  height: 1.4,
                ),
              ),

              SizedBox(height: 10),

              // 🔹 VIEW DETAILS (SEMUA CARD SAMA)
              Text(
                "View Details →",
                style: TextStyle(
                  color: Colors.blue,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        )
      ],
    ),
  );
}
}