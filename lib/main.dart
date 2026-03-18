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
      home: Scaffold(
        // Encabezado estilo STEAM
        appBar: AppBar(
          title: const Text(
            "STEAM",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
              color: Colors.white,
            ),
          ),
          backgroundColor: const Color(0xFF171a21), // Azul oscuro clásico de Steam
          centerTitle: true,
          elevation: 10,
        ),
        backgroundColor: Colors.grey[300], // Fondo para que resalten las tarjetas
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              children: const [
                // Tarjeta 1
                CustomCard(
                  title: "Judgment",
                  subtitle: "600MXN",
                  imageUrl: "https://raw.githubusercontent.com/Mulato-Aaron/imagenes1/refs/heads/main/juego1.jpg",
                ),
                SizedBox(height: 12),
                
                // Tarjeta 2
                CustomCard(
                  title: "Lost Judgment",
                  subtitle: "800MXN",
                  imageUrl: "https://raw.githubusercontent.com/Mulato-Aaron/imagenes1/refs/heads/main/Juego2.JPG",
                ),
                SizedBox(height: 12),

                // Tarjeta 3
                CustomCard(
                  title: "Devil May Cry 5",
                  subtitle: "549MXN",
                  imageUrl: "https://raw.githubusercontent.com/Mulato-Aaron/imagenes1/refs/heads/main/Juego3.jpg",
                ),
                SizedBox(height: 12),

                // Tarjeta 4
                CustomCard(
                  title: "Sons Of The Forest",
                  subtitle: "349MXN",
                  imageUrl: "https://raw.githubusercontent.com/Mulato-Aaron/imagenes1/refs/heads/main/Juego4.jpg",
                ),
                SizedBox(height: 12),

                // Tarjeta 5
                CustomCard(
                  title: "Metal Gear Rising",
                  subtitle: "349MXN",
                  imageUrl: "https://raw.githubusercontent.com/Mulato-Aaron/imagenes1/refs/heads/main/Juego5.jpg",
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class CustomCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String imageUrl;

  const CustomCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      clipBehavior: Clip.antiAlias, // Asegura que la imagen no se salga de los bordes redondeados
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: Row(
        children: [
          // Lado izquierdo: Imagen
          Container(
            width: 130,
            height: 130,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: NetworkImage(imageUrl),
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(width: 15),
          // Lado derecho: Información del juego
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w400,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1b2838), // Azul oscuro para el precio
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}