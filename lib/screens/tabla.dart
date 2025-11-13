import 'package:flutter/material.dart';

class TablaMotores extends StatelessWidget {
  const TablaMotores({super.key});

  @override
  Widget build(BuildContext context) {
    final motores = [
      {
        'nombre': 'Unity',
        'lenguaje': 'C#',
        'licencia': 'Gratis / Pago (según ingresos)',
        'plataformas': 'PC, Consolas, Móvil, Web, VR',
        'rendimiento': 'Muy bueno',
        'facilidad': 'Alta',
        'soporte': 'Excelente (gran comunidad)',
        'uso': 'Juegos 2D, 3D, simulaciones y VR',
        'popularidad': '★★★★★',
        'graficos': 'Muy buenos',
        'actualizaciones': 'Frecuentes',
        'tamaño_proyecto': 'Ideal para medianos/grandes',
        'imagen': 'assets/images/unit.jpg',
      },
      {
        'nombre': 'Unreal Engine 5',
        'lenguaje': 'C++ / Blueprints',
        'licencia': 'Gratis (royalties después de \$1M USD)',
        'plataformas': 'PC, Consolas, Móvil, VR',
        'rendimiento': 'Excepcional',
        'facilidad': 'Media',
        'soporte': 'Muy bueno (Epic Games)',
        'uso': 'AAA, cine, metaverso, arquitecturas',
        'popularidad': '★★★★★',
        'graficos': 'Los mejores del mercado',
        'actualizaciones': 'Constantes',
        'tamaño_proyecto': 'Ideal para grandes',
        'imagen': 'assets/images/unreal.jpg',
      },
      {
        'nombre': 'Godot Engine',
        'lenguaje': 'GDScript / C# / C++',
        'licencia': 'Open Source (MIT)',
        'plataformas': 'PC, Móvil, Web, Consolas',
        'rendimiento': 'Bueno',
        'facilidad': 'Alta',
        'soporte': 'Bueno (comunidad activa)',
        'uso': 'Indie 2D/3D, educativos, experimentales',
        'popularidad': '★★★★☆',
        'graficos': 'Buenos (en mejora constante)',
        'actualizaciones': 'Activas',
        'tamaño_proyecto': 'Ideal para pequeños/medianos',
        'imagen': 'assets/images/godot.jpg',
      },
      {
        'nombre': 'GameMaker Studio',
        'lenguaje': 'GML',
        'licencia': 'Pago',
        'plataformas': 'PC, Consolas, Web, Móvil',
        'rendimiento': 'Bueno',
        'facilidad': 'Muy alta',
        'soporte': 'Regular',
        'uso': 'Juegos 2D, pixel art, indies',
        'popularidad': '★★★★☆',
        'graficos': 'Limitados a 2D',
        'actualizaciones': 'Frecuentes',
        'tamaño_proyecto': 'Ideal para pequeños/medianos',
        'imagen': 'assets/images/gamemaker.jpg',
      },
      {
        'nombre': 'Construct 3',
        'lenguaje': 'JavaScript / Visual (sin código)',
        'licencia': 'Suscripción (Pago)',
        'plataformas': 'Web, Móvil, PC, Consolas',
        'rendimiento': 'Bueno en 2D',
        'facilidad': 'Extremadamente alta',
        'soporte': 'Excelente (foros y tutoriales)',
        'uso': 'Juegos educativos, móviles y HTML5',
        'popularidad': '★★★★☆',
        'graficos': 'Buenos (2D)',
        'actualizaciones': 'Constantes',
        'tamaño_proyecto': 'Ideal para pequeños',
        'imagen': 'assets/images/construc3.jpg',
      },
      {
        'nombre': 'RPG Maker MZ',
        'lenguaje': 'JavaScript / Plugins',
        'licencia': 'Pago único',
        'plataformas': 'PC, Web, Móvil',
        'rendimiento': 'Adecuado para RPGs 2D',
        'facilidad': 'Muy alta (drag & drop)',
        'soporte': 'Bueno (gran comunidad creativa)',
        'uso': 'Juegos de rol, narrativos y pixel art',
        'popularidad': '★★★★☆',
        'graficos': 'Limitados pero personalizables',
        'actualizaciones': 'Frecuentes',
        'tamaño_proyecto': 'Ideal para pequeños/medianos',
        'imagen': 'assets/images/RPGMAKER.png',
      },
      {
        'nombre': 'Cocos Creator',
        'lenguaje': 'JavaScript / TypeScript / C++',
        'licencia': 'Gratis (Open Source)',
        'plataformas': 'Móvil, Web, PC, Consolas',
        'rendimiento': 'Muy bueno (especialmente en móviles)',
        'facilidad': 'Media',
        'soporte': 'Bueno (Cocos Community)',
        'uso': 'Juegos 2D y 3D ligeros, móviles',
        'popularidad': '★★★☆☆',
        'graficos': 'Buenos (optimizado para móviles)',
        'actualizaciones': 'Activas',
        'tamaño_proyecto': 'Ideal para pequeños/medianos',
        'imagen': 'assets/images/cocos.jpg',
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FB),
      appBar: AppBar(
        title: const Text('Comparativa de Motores de Videojuegos',
            style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.indigo.shade600,
        foregroundColor: Colors.white,
        elevation: 5,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: motores.length,
        itemBuilder: (context, index) {
          final motor = motores[index];
          return Container(
            margin: const EdgeInsets.symmetric(vertical: 10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 12,
                  spreadRadius: 2,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 🧩 Datos del motor
                  Expanded(
                    flex: 2,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Center(
                          child: Text(
                            motor['nombre']!,
                            style: TextStyle(
                              color: Colors.indigo.shade700,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        ...[
                          ['Lenguaje', motor['lenguaje']],
                          ['Licencia', motor['licencia']],
                          ['Plataformas', motor['plataformas']],
                          ['Rendimiento', motor['rendimiento']],
                          ['Facilidad de uso', motor['facilidad']],
                          ['Soporte', motor['soporte']],
                          ['Uso principal', motor['uso']],
                          ['Popularidad', motor['popularidad']],
                          ['Calidad gráfica', motor['graficos']],
                          ['Actualizaciones', motor['actualizaciones']],
                          ['Tamaño ideal de proyecto', motor['tamaño_proyecto']],
                        ].map((e) => Padding(
                              padding: const EdgeInsets.symmetric(vertical: 3),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(
                                      width: 150,
                                      child: Text("${e[0]}:",
                                          style: const TextStyle(
                                              fontWeight: FontWeight.bold))),
                                  Expanded(
                                      child: Text(e[1]!,
                                          style: const TextStyle(height: 1.3))),
                                ],
                              ),
                            )),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  // 🖼️ Imagen del motor
                  if (motor['imagen'] != null)
                    Expanded(
                      flex: 1,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Image.asset(
                          motor['imagen']!,
                          height: 180,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
