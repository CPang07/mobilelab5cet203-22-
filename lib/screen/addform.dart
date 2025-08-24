import 'package:flutter/material.dart';
import '../models/dessertmenu.dart';

class AddForm extends StatefulWidget {
  const AddForm({super.key});

  @override
  State<AddForm> createState() => _AddFormState();
}

class _AddFormState extends State<AddForm> {
  final _formKey = GlobalKey<FormState>();

  String _name = '';
  String _component = '';
  int _price = 0;
  DessertType _type = DessertType.cake;
  DessertPic _dessertPic = DessertPic.cakeChoco; 

  void _save() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      Navigator.pop(
        context,
        DessertMenu(
          name: _name,
          type: _type,
          component: _component,
          price: _price,
          dessertPic: _dessertPic,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("เพิ่มข้อมูลขนมหวาน"),
        backgroundColor: const Color.fromARGB(255, 141, 255, 247),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              // ชื่อขนม
              TextFormField(
                decoration: const InputDecoration(
                  labelText: "ชื่อขนมหวาน",
                  border: OutlineInputBorder(),
                ),
                maxLength: 20,
                onSaved: (value) => _name = value!,
                validator: (value) =>
                    value!.isEmpty ? "กรุณากรอกชื่อขนม" : null,
              ),
              const SizedBox(height: 16),

              // ส่วนประกอบ
              TextFormField(
                decoration: const InputDecoration(
                  labelText: "ส่วนประกอบสำคัญ",
                  border: OutlineInputBorder(),
                ),
                maxLength: 100,
                onSaved: (value) => _component = value!,
              ),
              const SizedBox(height: 16),

              // ราคา
              TextFormField(
                decoration: const InputDecoration(
                  labelText: "ราคา",
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                onSaved: (value) => _price = int.parse(value!),
                validator: (value) =>
                    value!.isEmpty ? "กรุณากรอกราคา" : null,
              ),
              const SizedBox(height: 16),

              // ประเภทขนม
              DropdownButtonFormField<DessertType>(
                value: _type,
                decoration: const InputDecoration(
                  labelText: "ประเภทขนม",
                  border: OutlineInputBorder(),
                ),
                items: DessertType.values.map((type) {
                  return DropdownMenuItem(
                    value: type,
                    child: Text(getThaiLabel(type)),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _type = value!;
                  });
                },
              ),
              const SizedBox(height: 16),

              // เลือกรูป (Dropdown มีรูป + ข้อความ)
              DropdownButtonFormField<DessertPic>(
                value: _dessertPic,
                decoration: const InputDecoration(
                  labelText: "เลือกรายการขนม",
                  border: OutlineInputBorder(),
                ),
                items: DessertPic.values.map((pic) {
                  return DropdownMenuItem(
                    value: pic,
                    child: Row(
                      children: [
                        Image.asset(
                          pic.image,
                          width: 30,
                          height: 30,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return const Icon(Icons.broken_image,
                                size: 24, color: Colors.red);
                          },
                        ),
                        const SizedBox(width: 10),
                        Text(pic.nameDessert),
                      ],
                    ),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _dessertPic = value!;
                  });
                },
              ),
              const SizedBox(height: 20),

              // ปุ่มบันทึก
              ElevatedButton(
                onPressed: _save,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: const Text(
                  "บันทึก",
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
