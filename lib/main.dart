import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MiPagina(),
    );
  }
}

class MiPagina extends StatelessWidget {
  const MiPagina({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Práctica de Widgets"),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              // =======================
              // 1️⃣ WIDGET TEXT
              // =======================
              const Text(
                "Este es un Text Widget",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),

              const SizedBox(height: 20),

              // =======================
              // 2️⃣ WIDGET CONTAINER
              // =======================
              Container(
                width: 200,
                height: 100,
                decoration: BoxDecoration(
                  color: Colors.orange,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: const Center(
                  child: Text(
                    "Soy un Container",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // =======================
              // 3️⃣ WIDGET ROW
              // =======================
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Text("Uno"),
                  SizedBox(width: 10),
                  Text("Dos"),
                  SizedBox(width: 10),
                  Text("Tres"),
                ],
              ),

              const SizedBox(height: 20),

              // =======================
              // 4️⃣ WIDGET COLUMN
              // =======================
              const Column(
                children: [
                  Text("Primero"),
                  SizedBox(height: 5),
                  Text("Segundo"),
                  SizedBox(height: 5),
                  Text("Tercero"),
                ],
              ),

              const SizedBox(height: 20),

              // =======================
              // 5️⃣ WIDGET STACK
              // =======================
              Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    width: 150,
                    height: 150,
                    color: Colors.green,
                  ),
                  const Text(
                    "Encima",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // =======================
              // 6️⃣ WIDGET ICON
              // =======================
              const Icon(
                Icons.star,
                color: Colors.red,
                size: 60,
              ),

              const SizedBox(height: 20),

              // =======================
              // 7️⃣ WIDGET CARD
              // =======================
              Card(
                elevation: 8,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Container(
                  width: 250,
                  padding: const EdgeInsets.all(20),
                  child: const Column(
                    children: [
                      Text(
                        "Soy una Card",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 10),
                      Text("Las cards se usan mucho en apps modernas"),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // =======================
              // 8️⃣ WIDGET BUTTON
              // =======================
              ElevatedButton(
                onPressed: () {
                  print("Botón presionado");
                },
                child: const Text("Presióname"),
              ),

              const SizedBox(height: 40),

            ],
          ),
        ),
      ),
    );
  }
}
