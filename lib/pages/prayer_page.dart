import 'package:flutter/material.dart';
import '../services/api_services.dart';
import '../models/prayer_model.dart';

class PrayerPage extends StatefulWidget {
  @override
  State<PrayerPage> createState() => _PrayerPageState();
}

class _PrayerPageState extends State<PrayerPage> {
  late Future<List<Prayer>> prayer;

  @override
  void initState() {
    super.initState();
    prayer = ApiService.getPrayerTimes();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF5F7FA),

      body: FutureBuilder<List<Prayer>>(
        future: prayer,
        builder: (context, snapshot) {
          if (snapshot.hasData) {

            final list = snapshot.data!;
            final today = DateTime.now().day;
            final item = list.length >= today
                ? list[today - 1]
                : list.last;

            return SafeArea( // ✅ FIX UTAMA ADA DI SINI
              child: ListView(
                padding: EdgeInsets.all(20),
                children: [

                  /// 🔥 HEADER (SAMA PERSIS DENGAN PORTFOLIO)
                  Row(
                    children: [
                      Icon(Icons.menu, color: Color(0xFF003D91)),

                      SizedBox(width: 12),

                      Text(
                        "Jadwal Shalat",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                          color: Color(0xFF003D91),
                        ),
                      ),

                      Spacer(),

                      CircleAvatar(
                        radius: 18,
                        backgroundImage:
                            NetworkImage("https://i.pravatar.cc/100"),
                      )
                    ],
                  ),

                  SizedBox(height: 25),

                  /// 🔥 HERO CARD
                  Container(
                    padding: EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Color(0xFF003D91), Color(0xFF2455AF)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(25),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.blue.withOpacity(0.3),
                          blurRadius: 20,
                        )
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        Text("MENDATANG",
                            style: TextStyle(
                                color: Colors.blue[100], fontSize: 12)),

                        SizedBox(height: 5),

                        Text("Dzuhur",
                            style: TextStyle(
                                fontSize: 32,
                                fontWeight: FontWeight.bold,
                                color: Colors.white)),

                        SizedBox(height: 5),

                        Row(
                          children: [
                            Icon(Icons.access_time,
                                color: Colors.white70, size: 18),
                            SizedBox(width: 5),
                            Text(item.dzuhur,
                                style: TextStyle(color: Colors.white70)),
                          ],
                        ),

                        SizedBox(height: 15),

                        Container(
                          padding: EdgeInsets.all(15),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Provinsi Jawa Barat",
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold)),
                              Text("Hari ini",
                                  style: TextStyle(color: Colors.white70)),

                              SizedBox(height: 10),

                              Container(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 6),
                                decoration: BoxDecoration(
                                  color: Colors.teal,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text("BANDUNG",
                                    style: TextStyle(
                                        color: Colors.white, fontSize: 12)),
                              )
                            ],
                          ),
                        ),

                        SizedBox(height: 15),

                        Row(
                          children: [
                            Expanded(
                              child: Container(
                                height: 4,
                                decoration: BoxDecoration(
                                  color: Colors.white24,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: FractionallySizedBox(
                                  widthFactor: 0.6,
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: 10),
                            Text("2 jam lagi",
                                style: TextStyle(
                                    color: Colors.white70, fontSize: 12))
                          ],
                        )
                      ],
                    ),
                  ),

                  SizedBox(height: 30),

                  Text("Jadwal Harian",
                      style: TextStyle(
                          fontSize: 24, fontWeight: FontWeight.bold)),

                  Text("Waktu setempat untuk Jawa Barat",
                      style: TextStyle(color: Colors.grey)),

                  SizedBox(height: 20),

                  buildItem("Subuh", item.subuh),
                  buildItem("Terbit", item.terbit),
                  buildItem("Dzuhur", item.dzuhur, active: true),
                  buildItem("Ashar", item.ashar),
                  buildItem("Maghrib", item.maghrib),
                  buildItem("Isya", item.isya),

                  SizedBox(height: 30),

                  Container(
                    height: 150,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      image: DecorationImage(
                        image: NetworkImage(
                            "https://picsum.photos/500/300?mosque"),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                  SizedBox(height: 20),

                  Container(
                    padding: EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.teal,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Arah Kiblat",
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold)),
                        Text("295° dari lokasi",
                            style: TextStyle(color: Colors.white70)),

                        SizedBox(height: 15),

                        Container(
                          width: double.infinity,
                          padding: EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Center(
                            child: Text("Buka Kompas",
                                style: TextStyle(color: Colors.teal)),
                          ),
                        )
                      ],
                    ),
                  )
                ],
              ),
            );
          }

          if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          }

          return Center(child: CircularProgressIndicator());
        },
      ),
    );
  }

  Widget buildItem(String title, String time, {bool active = false}) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: active ? Color(0xFF003D91) : Colors.grey[200],
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title,
              style: TextStyle(
                  color: active ? Colors.white : Colors.black)),
          Text(time,
              style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: active ? Colors.white : Colors.blue)),
        ],
      ),
    );
  }
}