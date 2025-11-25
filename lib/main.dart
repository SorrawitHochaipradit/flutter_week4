import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'My Favorite Dogs',
      // เปลี่ยนธีมเป็นสีส้ม/น้ำตาล ให้เข้ากับน้องหมา
      theme: ThemeData(primarySwatch: Colors.brown), 
      home: const MyInterestPage(),
    );
  }
}

// 1. Model (โครงสร้างข้อมูล)
class PetData {
  final String name;      // ชื่อ
  final String breed;     // สายพันธุ์
  final String gender;    // เพศ
  final String age;       // อายุ
  final String imageUrl;  // ลิงก์รูปภาพ

  PetData({
    required this.name,
    required this.breed,
    required this.gender,
    required this.age,
    required this.imageUrl,
  });
}

class MyInterestPage extends StatefulWidget {
  const MyInterestPage({super.key});

  @override
  State<MyInterestPage> createState() => _MyInterestPageState();
}

class _MyInterestPageState extends State<MyInterestPage> {
  // 2. รายการข้อมูลสุนัข 3 สายพันธุ์ (โกลเด้น, ไซบีเรียน, ชิวาวา)
  final List<PetData> myPets = [
    PetData(
      name: "คูเปอร์ (Cooper)",
      breed: "Golden Retriever (โกลเด้น)",
      gender: "ผู้ (Male)",
      age: "2 ปี",
      imageUrl: "https://images.unsplash.com/photo-1633722715463-d30f4f325e24?w=500",
    ),
    PetData(
      name: "สกาย (Sky)",
      breed: "Siberian Husky (ไซบีเรียน)",
      gender: "ผู้ (Male)",
      age: "1 ปี 5 เดือน",
      imageUrl: "https://www.sentangsedtee.com/wp-content/uploads/2017/08/19149350_742875502538802_1417261338669357754_n.jpg",
    ),
    PetData(
      name: "จีจี้ (Gigi)",
      breed: "Chihuahua (ชิวาวา)",
      gender: "เมีย (Female)",
      age: "3 ปี",
      imageUrl: "https://www.thaipedigree.com/static/articles/0d4b4672e68d59f5cad2768396728a464504b96c11bd440e08f22966473f537d.jpeg",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("สุนัขสายพันธุ์โปรด 🐕"), // แก้หัวข้อ
        centerTitle: true,
      ),
      body: Container(
        color: Colors.brown[50], // พื้นหลังสีครีมอ่อนๆ
        child: ListView.builder(
          itemCount: myPets.length,
          padding: const EdgeInsets.all(16),
          itemBuilder: (context, index) {
            final pet = myPets[index];

            return Card(
              margin: const EdgeInsets.only(bottom: 20),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              elevation: 5,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ส่วนรูปภาพ
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
                    child: Image.network(
                      pet.imageUrl,
                      height: 250, // เพิ่มความสูงรูปนิดนึงให้เห็นชัด
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => 
                        Container(height: 200, color: Colors.grey, child: const Center(child: Icon(Icons.error))),
                    ),
                  ),
                  
                  // ส่วนเนื้อหา
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          pet.name,
                          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.brown),
                        ),
                        const SizedBox(height: 10),
                        _buildInfoRow(Icons.pets, "สายพันธุ์:", pet.breed),
                        _buildInfoRow(Icons.male, "เพศ:", pet.gender),
                        _buildInfoRow(Icons.cake, "อายุ:", pet.age),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6), // เว้นระยะห่างบรรทัดเพิ่มนิดหน่อย
      child: Row(
        children: [
          Icon(icon, size: 22, color: Colors.brown[400]),
          const SizedBox(width: 10),
          Text(label, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(width: 8),
          Text(value, style: const TextStyle(fontSize: 16)),
        ],
      ),
    );
  }
}