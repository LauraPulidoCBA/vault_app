import 'package:flutter/material.dart';
import '../models/prenda_model.dart';

class AddPrendaScreen extends StatefulWidget {
  @override
  _AddPrendaScreenState createState() => _AddPrendaScreenState();
}

class _AddPrendaScreenState extends State<AddPrendaScreen> {
  final _nombreController = TextEditingController();
  final _urlController = TextEditingController();
  String _categoriaSeleccionada = "Botas"; 

  final List<String> categorias = [
    "Botas",
    "Sneakers Jordan",
    "Chaquetas Carhartt",
    "Camisetas Stussy"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Añadir Prenda")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(controller: _nombreController, decoration: const InputDecoration(labelText: "Nombre")),
            TextField(controller: _urlController, decoration: const InputDecoration(labelText: "URL Imagen")),
            const SizedBox(height: 20),
            DropdownButtonFormField<String>(
              value: _categoriaSeleccionada,
              items: categorias.map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(),
              onChanged: (value) {
                setState(() {
                  _categoriaSeleccionada = value!;
                });
              },
              decoration: const InputDecoration(labelText: "Categoría"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              child: const Text("Guardar"),
              onPressed: () {
                final prenda = Prenda(
                  nombre: _nombreController.text,
                  urlImagen: _urlController.text,
                  categoria: _categoriaSeleccionada,
                );
                Navigator.pop(context, prenda);
              },
            )
          ],
        ),
      ),
    );
  }
}

