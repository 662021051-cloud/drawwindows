import 'package:flutter/material.dart';

class Firstpage extends StatelessWidget {
  const Firstpage({super.key});

  final Color pastelPink = const Color(0xFFF8BBD0);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: pastelPink,
      appBar: AppBar(
        backgroundColor: pastelPink,
        elevation: 0,
        title: const Text(
          "สถานที่ที่อยากไป",
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: const [
            Expanded(
              child: PlaceCard(
                imageUrl:
                    "https://www.krungsricard.com/KrungsriCreditCard/media/html/fuji-01m.jpg",
                title: "ภูเขาไฟฟูจิ (Mount Fuji)",
                description:
                    "• ภูเขาไฟที่สูงที่สุดในญี่ปุ่น (3,776 เมตร)\n"
                    "• ยังมีพลัง แต่ไม่ปะทุตั้งแต่ปี ค.ศ. 1707\n"
                    "• เป็นสัญลักษณ์ทางวัฒนธรรมและศิลปะของญี่ปุ่น\n"
                    "• มรดกโลกยูเนสโก ปี ค.ศ. 2013\n"
                    "• ตั้งอยู่เกาะฮอนชู ใกล้กรุงโตเกียว\n\n"
                    "⭐ รีวิว: 4.8 / 5",
              ),
            ),

            SizedBox(height: 12),

            Expanded(
              child: PlaceCard(
                imageUrl:
                    "https://upload.wikimedia.org/wikipedia/commons/thumb/8/85/Saint_Basil%27s_Cathedral_and_the_Red_Square.jpg/330px-Saint_Basil%27s_Cathedral_and_the_Red_Square.jpg",
                title: "กรุงมอสโก ประเทศรัสเซีย (Moscow)",
                description:
                    "• ก่อตั้งในปี ค.ศ. 1147\n"
                    "• ศูนย์กลางอำนาจทางการเมืองของรัสเซีย\n"
                    "• เคยย้ายเมืองหลวงไปเซนต์ปีเตอร์เบิร์ก\n"
                    "• กลับมาเป็นเมืองหลวงอีกครั้งในปี ค.ศ. 1918\n"
                    "• เป็นเมืองหลวงของรัสเซียจนถึงปัจจุบัน\n\n"
                    "⭐ รีวิว: 4.8 / 5",
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// 🗺️ Card แสดงสถานที่
class PlaceCard extends StatelessWidget {
  final String imageUrl;
  final String title;
  final String description;

  const PlaceCard({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 6,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(20),
            ),
            child: Image.network(
              imageUrl,
              height: 140,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      description,
                      style: const TextStyle(fontSize: 15),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
