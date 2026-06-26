import 'package:flutter/material.dart';
import 'package:palette_generator/palette_generator.dart';
import '../models/prenda_model.dart';

class PrendaCard extends StatefulWidget {
  final Prenda prenda;

  const PrendaCard({required this.prenda, super.key});

  @override
  State<PrendaCard> createState() => _PrendaCardState();
}

class _PrendaCardState extends State<PrendaCard> {
  Color? colorPredominante;
  Color textColor = Colors.white;

  @override
  void initState() {
    super.initState();
    _extraerColor();
  }

  Future<void> _extraerColor() async {
    final palette = await PaletteGenerator.fromImageProvider(
      NetworkImage(widget.prenda.urlImagen),
      size: const Size(300, 300), // 🔥 analiza toda la imagen
      maximumColorCount: 20,      // 🔥 más colores para mayor precisión
    );

    // 🔥 Tomamos el color dominante real
    final Color dominante = palette.dominantColor?.color ?? Colors.grey;

    setState(() {
      colorPredominante = dominante;
      textColor = _esColorOscuro(dominante) ? Colors.white : Colors.black;
    });
  }

  bool _esColorOscuro(Color color) {
    final double luminancia = (0.299 * color.red +
        0.587 * color.green +
        0.114 * color.blue) / 255;
    return luminancia < 0.5;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
      child: Card(
        elevation: 6,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        color: colorPredominante ?? Colors.grey[300],
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  widget.prenda.urlImagen,
                  height: 200,
                  width: double.infinity,
                  fit: BoxFit.contain, // 🔥 muestra la imagen completa
                ),
              ),
              const SizedBox(height: 12),
              Text(
                widget.prenda.nombre,
                style: TextStyle(
                  color: textColor,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                widget.prenda.categoria,
                style: TextStyle(color: textColor.withOpacity(0.7), fontSize: 16),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
