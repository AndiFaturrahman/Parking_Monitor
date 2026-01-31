import 'package:flutter/material.dart';
import 'dart:async';
import 'dart:math';

void main() {
  runApp(const ParkingApp());
}

class ParkingApp extends StatelessWidget {
  const ParkingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'IT Techno Solutindo Parking',
      theme: ThemeData(
        brightness: Brightness.dark,
        fontFamily: 'Roboto',
        scaffoldBackgroundColor: Colors.black,
      ),
      home: const JumboParkingPage(),
    );
  }
}

class ParkingLevel {
  final String id;
  final String levelName;
  final int available;
  final int capacity;

  ParkingLevel({
    required this.id,
    required this.levelName,
    required this.available,
    required this.capacity,
  });

  int get used => capacity - available;
  bool get isFull => available == 0;
}

class JumboParkingPage extends StatefulWidget {
  const JumboParkingPage({super.key});

  @override
  State<JumboParkingPage> createState() => _JumboParkingPageState();
}

class _JumboParkingPageState extends State<JumboParkingPage> {
  // Data Lantai 1 (Utama)
  ParkingLevel currentFloor = ParkingLevel(id: 'l1', levelName: "LANTAI 1", available: 142, capacity: 200);
  
  // Data Lantai Lain (Harus 4 item agar pas 2x2)
  List<ParkingLevel> otherFloors = [
    ParkingLevel(id: 'l4', levelName: "L4", available: 90, capacity: 120),
    ParkingLevel(id: 'l3', levelName: "L3", available: 15, capacity: 100),
    ParkingLevel(id: 'l2', levelName: "L2", available: 46, capacity: 150),
    ParkingLevel(id: 'b1', levelName: "Basement", available: 5, capacity: 80),
  ];

  late Timer _clockTimer;
  late Timer _simulationTimer;
  String _timeString = "";

  @override
  void initState() {
    super.initState();
    _updateTime();
    _clockTimer = Timer.periodic(const Duration(seconds: 1), (Timer t) => _updateTime());
    _simulationTimer = Timer.periodic(const Duration(seconds: 2), (Timer t) => _simulateData());
  }

  @override
  void dispose() {
    _clockTimer.cancel();
    _simulationTimer.cancel();
    super.dispose();
  }

  void _simulateData() {
    setState(() {
      final random = Random();
      // Update Lantai 1
      if (random.nextBool()) {
        int change = random.nextBool() ? -1 : 1;
        int newAvail = (currentFloor.available + change).clamp(0, currentFloor.capacity);
        currentFloor = ParkingLevel(
          id: currentFloor.id, levelName: currentFloor.levelName, 
          available: newAvail, capacity: currentFloor.capacity
        );
      }
      // Update Lantai Lain
      int idx = random.nextInt(otherFloors.length);
      int changeOther = random.nextBool() ? -1 : 1;
      int newAvailOther = (otherFloors[idx].available + changeOther).clamp(0, otherFloors[idx].capacity);
      
      List<ParkingLevel> newList = List.from(otherFloors);
      newList[idx] = ParkingLevel(
        id: otherFloors[idx].id, levelName: otherFloors[idx].levelName, 
        available: newAvailOther, capacity: otherFloors[idx].capacity
      );
      otherFloors = newList;
    });
  }

  void _updateTime() {
    final DateTime now = DateTime.now();
    setState(() {
      _timeString = "${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}";
    });
  }

  @override
  Widget build(BuildContext context) {
    // Mengambil ukuran layar total
    double h = MediaQuery.of(context).size.height;
    double w = MediaQuery.of(context).size.width;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF0F2027), Color(0xFF203A43), Color(0xFF2C5364)],
          ),
        ),
        child: SafeArea(
          // SafeArea menjamin tidak tertutup poni HP/Bezel TV
          child: Column(
            children: [
              // =========================================
              // 1. HEADER (8% Tinggi Layar)
              // =========================================
              Expanded(
                flex: 8, 
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("IT TECHNO SOLUTINDO", 
                            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: h * 0.02)),
                          Text("Parking Monitor System", 
                            style: TextStyle(color: Colors.cyanAccent, fontSize: h * 0.012)),
                        ],
                      ),
                      Text(_timeString, 
                        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: h * 0.04)),
                    ],
                  ),
                ),
              ),

              // =========================================
              // 2. HERO CONTENT LANTAI 1 (60% Tinggi Layar)
              // =========================================
              Expanded(
                flex: 60,
                child: Container(
                  width: double.infinity,
                  margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFB300).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(30),
                    border: Border.all(color: const Color(0xFFFFB300).withOpacity(0.6), width: 3),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Spacer atas sedikit
                      Spacer(flex: 2),

                      // Badge Lokasi
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: w * 0.05, vertical: h * 0.008),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFB300),
                          borderRadius: BorderRadius.circular(50)
                        ),
                        child: Text("LOKASI ANDA SAAT INI", 
                          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w800, fontSize: h * 0.016)),
                      ),
                      
                      Spacer(flex: 1),

                      // JUDUL LANTAI 1
                      Text("LANTAI 1", 
                        style: TextStyle(fontSize: h * 0.08, fontWeight: FontWeight.w900, color: Colors.white, height: 1.0)),

                      Spacer(flex: 2),

                      // GAUGE RAKSASA (Lingkaran)
                      Expanded(
                        flex: 15, 
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            // 1. Lingkaran Background & Progress
                            AspectRatio(
                              aspectRatio: 1,
                              child: Padding(
                                padding: const EdgeInsets.all(10.0), // Jarak luar agar tidak mepet kotak
                                child: CircularProgressIndicator(
                                  value: currentFloor.used / currentFloor.capacity,
                                  strokeWidth: w * 0.05, // Sedikit dipertipis biar elegan (0.06 -> 0.05)
                                  backgroundColor: Colors.white10,
                                  valueColor: AlwaysStoppedAnimation<Color>(currentFloor.isFull ? Colors.red : const Color(0xFFFFB300)),
                                ),
                              ),
                            ),
                            
                            // 2. Teks Angka (Dikasih Padding Besar biar masuk ke dalam)
                            AspectRatio(
                              aspectRatio: 1,
                              child: Padding(
                                // INI KUNCINYA: Memberi jarak 15% dari pinggir lingkaran
                                padding: EdgeInsets.all(w * 0.12), 
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Expanded(
                                      flex: 3,
                                      child: FittedBox(
                                        fit: BoxFit.contain, // Memastikan angka muat pas
                                        child: Text("${currentFloor.available}", 
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold, 
                                            color: currentFloor.isFull ? Colors.red : const Color(0xFFFFB300), 
                                            height: 1.0,
                                            // Shadow biar angka lebih timbul dan jelas
                                            shadows: [
                                              Shadow(blurRadius: 10, color: Colors.black.withOpacity(0.5), offset: const Offset(2, 2))
                                            ]
                                          )
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      flex: 1,
                                      child: FittedBox(
                                        fit: BoxFit.scaleDown,
                                        child: Text("SLOT KOSONG", // Huruf Kapital semua biar rapi
                                          style: TextStyle(
                                            color: Colors.white70, 
                                            fontWeight: FontWeight.w600,
                                            letterSpacing: 2.0 // Huruf direnggangkan biar elegan
                                          )
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            )
                          ],
                        ),
                      ),

                      Spacer(flex: 2),

                      // 3 KOTAK INFO
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            _buildDetailBox("TERPAKAI", "${currentFloor.used}", Colors.redAccent, h),
                            Container(width: 2, height: h * 0.06, color: Colors.white24),
                            _buildDetailBox("KAPASITAS", "${currentFloor.capacity}", Colors.white, h),
                            Container(width: 2, height: h * 0.06, color: Colors.white24),
                            _buildDetailBox("TERSEDIA", "${currentFloor.available}", const Color(0xFFFFB300), h),
                          ],
                        ),
                      ),
                      
                      Spacer(flex: 2),
                    ],
                  ),
                ),
              ),

              // =========================================
              // 3. OTHER FLOORS (32% Tinggi Layar)
              // =========================================
              Expanded(
                flex: 32,
                child: Container(
                  padding: const EdgeInsets.all(12),
                  color: Colors.black38,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Text("LANTAI LAIN :", 
                          style: TextStyle(color: Colors.cyanAccent, fontWeight: FontWeight.w900, fontSize: h * 0.022)),
                      ),
                      
                      // PENGGANTI GRIDVIEW (Agar 100% Pas tanpa Scroll)
                      // Kita pakai Column > Row > Expanded. 
                      // Ini teknik "Anti-Scroll" paling ampuh.
                      Expanded(
                        child: Column(
                          children: [
                            // Baris 1 (L4 & L3)
                            Expanded(
                              child: Row(
                                children: [
                                  Expanded(child: _buildSmallCard(otherFloors[0], h)),
                                  const SizedBox(width: 10),
                                  Expanded(child: _buildSmallCard(otherFloors[1], h)),
                                ],
                              ),
                            ),
                            const SizedBox(height: 10),
                            // Baris 2 (L2 & B1)
                            Expanded(
                              child: Row(
                                children: [
                                  Expanded(child: _buildSmallCard(otherFloors[2], h)),
                                  const SizedBox(width: 10),
                                  Expanded(child: _buildSmallCard(otherFloors[3], h)),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Widget Kotak Detail (Terpakai/Kapasitas)
  Widget _buildDetailBox(String label, String value, Color color, double h) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        FittedBox(
          child: Text(value, 
            style: TextStyle(fontSize: h * 0.045, fontWeight: FontWeight.w900, color: color)),
        ),
        Text(label, 
          style: TextStyle(fontSize: h * 0.012, color: Colors.white60, fontWeight: FontWeight.bold)),
      ],
    );
  }

  // Widget Kartu Kecil (Footer)
  Widget _buildSmallCard(ParkingLevel level, double h) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1E2A38),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white24, width: 1.5),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(level.levelName, 
                style: TextStyle(fontSize: h * 0.022, fontWeight: FontWeight.bold, color: Colors.white70)),
              FittedBox(
                child: Text(level.isFull ? "FULL" : "${level.available}", 
                  style: TextStyle(fontSize: h * 0.04, fontWeight: FontWeight.w900, color: level.isFull ? Colors.red : Colors.cyanAccent)),
              ),
            ],
          ),
          Divider(color: Colors.white12, height: h * 0.015),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Terpakai:", style: TextStyle(fontSize: h * 0.014, color: Colors.white38)),
              Text("${level.used} / ${level.capacity}", style: TextStyle(fontSize: h * 0.016, color: Colors.white, fontWeight: FontWeight.bold)),
            ],
          )
        ],
      ),
    );
  }
}