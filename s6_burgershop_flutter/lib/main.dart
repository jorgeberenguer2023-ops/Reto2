import 'package:flutter/material.dart';

void main() {
  runApp(const CamisetaShopApp());
}

class CamisetaShopApp extends StatelessWidget {
  const CamisetaShopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tienda de Camisetas',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
        useMaterial3: true,
      ),
      home: const PantallaCatalogo(),
    );
  }
}

class Camiseta {
  final String nombre;
  final String precio;
  final double precios;
  final String imagenAsset;

  const Camiseta({
    required this.nombre,
    required this.precio,
    required this.precios,
    required this.imagenAsset,
  });
}

final List<Camiseta> catalogoCamisetas = [
  const Camiseta(
    nombre: "Camiseta Básica Negra",
    precio: "14,99 €",
    precios: 14.99,
    imagenAsset: "assets/images/camiseta1.jpg",
  ),
  const Camiseta(
    nombre: "Camiseta Estampada Retro",
    precio: "19,99 €",
    precios: 19.99,
    imagenAsset: "assets/images/camiseta2.jpg",
  ),
  const Camiseta(
    nombre: "Camiseta Oversize Blanca",
    precio: "17,50 €",
    precios: 17.50,
    imagenAsset: "assets/images/camiseta3.jpg",
  ),
  const Camiseta(
    nombre: "Camiseta Deportiva",
    precio: "22,00 €",
    precios: 22.00,
    imagenAsset: "assets/images/camiseta4.jpg",
  ),
  const Camiseta(
    nombre: "Camiseta Manga Larga",
    precio: "18,99 €",
    precios: 18.99,
    imagenAsset: "assets/images/camiseta5.jpg",
  ),
  const Camiseta(
    nombre: "Camiseta Vintage",
    precio: "21,50 €",
    precios: 21.50,
    imagenAsset: "assets/images/camiseta6.jpg",
  ),
];

class PantallaCatalogo extends StatelessWidget {
  const PantallaCatalogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

        appBar: AppBar(title: const Text('Tienda de Camisetas')),
      body: LayoutBuilder(
        builder: ( context,  constraints) {
          const double anchoMinimo = 250;
          const double espacio = 16;
          final double anchoUtil = constraints.maxWidth - (espacio * 2);
          int columnas = ((anchoUtil + espacio ) / (anchoMinimo + espacio)).floor();
          if (columnas < 1) columnas = 1;

          return GridView(
            padding: const EdgeInsets.all(espacio), // margen alrededor de la rejilla de camisetas
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: columnas, // movil vertical 1 horizontal 3
              crossAxisSpacing: espacio, // hueco vertical entre tarjetas
              mainAxisSpacing: espacio, // hueco horizontal entre columnas
              mainAxisExtent: 340, // altura de cada tarjeta
            ),
            itemCount: catalogoCamisetas.length,
            itemBuilder: (context, index) {
            final camiseta = catalogoCamisetas[index];
            return CardCamiseta(
          )
        }
      ),
      )

  }
}
