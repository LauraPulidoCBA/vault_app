import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/prenda_model.dart';
import '../widgets/prenda_card_widget.dart';
import 'add_prenda_screen.dart';

class VaultScreen extends StatefulWidget {
  @override
  _VaultScreenState createState() => _VaultScreenState();
}

class _VaultScreenState extends State<VaultScreen> {
  List<Prenda> prendas = [];

  @override
  void initState() {
    super.initState();
    _cargarPrendas();
  }

  Future<void> _cargarPrendas() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getStringList('prendas') ?? [];
    setState(() {
      prendas = data.map((e) {
        final jsonMap = jsonDecode(e);
        return Prenda(
          nombre: jsonMap['nombre'],
          urlImagen: jsonMap['urlImagen'],
          categoria: jsonMap['categoria'],
        );
      }).toList();
    });
  }

  Future<void> _guardarPrendas() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prendas.map((p) => jsonEncode({
          'nombre': p.nombre,
          'urlImagen': p.urlImagen,
          'categoria': p.categoria,
        })).toList();
    await prefs.setStringList('prendas', data);
  }

  void _agregarPrenda(Prenda prenda) {
    setState(() {
      prendas.add(prenda);
    });
    _guardarPrendas();
  }

  void _eliminarPrenda(int index) {
    setState(() {
      prendas.removeAt(index);
    });
    _guardarPrendas();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Prendas Exclusivas")),
      body: ListView.builder(
        itemCount: prendas.length,
        itemBuilder: (context, index) {
          final prenda = prendas[index];
          return Dismissible(
            key: Key(prenda.nombre + index.toString()),
            direction: DismissDirection.endToStart,
            background: Container(
              color: Colors.red,
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: const Icon(Icons.delete, color: Colors.white),
            ),
            onDismissed: (_) => _eliminarPrenda(index),
            child: PrendaCard(prenda: prenda),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          final nuevaPrenda = await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => AddPrendaScreen()),
          );
          if (nuevaPrenda != null) _agregarPrenda(nuevaPrenda);
        },
      ),
    );
  }
}
