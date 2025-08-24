import 'package:flutter/material.dart';
import '../models/dessertmenu.dart';
import 'addform.dart';

class Item extends StatefulWidget {
  const Item({super.key});

  @override
  State<Item> createState() => _ItemState();
}

class _ItemState extends State<Item> {
  // สีพื้นหลังตามประเภท
  Color getBackgroundColor(DessertType type) {
    switch (type) {
      case DessertType.cake:
        return const Color.fromARGB(255, 255, 232, 182);
      case DessertType.iceCream:
        return const Color(0xFFB3E5FC);
      case DessertType.thaiDessert:
        return const Color(0xFFC8E6C9);
      case DessertType.bakery:
        return const Color.fromARGB(255, 255, 255, 159);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("ร้านขนมหวาน"),
        backgroundColor: const Color.fromARGB(255, 141, 255, 247),
        centerTitle: true,
      ),
      body: desserts.isEmpty
          ? const Center(
              child: Text(
                "ยังไม่มีออเดอร์",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey,
                ),
              ),
            )
          : ListView.builder(
              itemCount: desserts.length,
              itemBuilder: (context, index) {
                final dessert = desserts[index];
                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: getBackgroundColor(dessert.type),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 4,
                        offset: Offset(2, 2),
                      ),
                    ],
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              dessert.name,
                              style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              "ประเภท : ${getThaiLabel(dessert.type)}",
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text("ส่วนประกอบ : ${dessert.component}"),
                            Text(
                              "ราคา : ${dessert.price} บาท",
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.green,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.asset(
                          dessert.dessertPic.image, // ✅ ใช้จาก enum
                          width: 100,
                          height: 100,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              width: 100,
                              height: 100,
                              color: Colors.grey[300],
                              child: const Icon(Icons.broken_image,
                                  size: 40, color: Colors.red),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),

      // ปุ่มเพิ่มเมนู
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color.fromARGB(255, 87, 255, 193),
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddForm()),
          );

          if (result is DessertMenu) {
            setState(() {
              desserts.add(result);
            });
          }
        },
        child: const Icon(Icons.add, size: 32, color: Colors.white),
      ),
    );
  }
}
