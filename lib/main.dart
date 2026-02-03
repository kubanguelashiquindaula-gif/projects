import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';

void main() {
  runApp(const InventarioApp());
}

class InventarioApp extends StatelessWidget {
  const InventarioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Inventario Fotografico',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueGrey),
        useMaterial3: true,
      ),
      home: const InventarioHomePage(),
    );
  }
}

class InventarioHomePage extends StatefulWidget {
  const InventarioHomePage({super.key});

  @override
  State<InventarioHomePage> createState() => _InventarioHomePageState();
}

class _InventarioHomePageState extends State<InventarioHomePage> {
  final TextEditingController _etiquetaController = TextEditingController();
  final ImagePicker _picker = ImagePicker();

  @override
  void dispose() {
    _etiquetaController.dispose();
    super.dispose();
  }

  Future<Directory> _inventarioDirectory(String etiqueta) async {
    final baseDir = await getApplicationDocumentsDirectory();
    final dir = Directory('${baseDir.path}/inventario/$etiqueta');
    if (!await dir.exists()) {
      await dir.create(recursive: true);
    }
    return dir;
  }

  String _etiquetaValue() => _etiquetaController.text.trim();

  Future<void> _captureAndSave(String fileName) async {
    final etiqueta = _etiquetaValue();
    if (etiqueta.isEmpty) {
      _showMessage('Informe o numero da etiqueta antes de fotografar.');
      return;
    }

    final XFile? photo = await _picker.pickImage(source: ImageSource.camera);
    if (photo == null) {
      return;
    }

    final dir = await _inventarioDirectory(etiqueta);
    final targetPath = '${dir.path}/$fileName';
    await photo.saveTo(targetPath);

    _showMessage('Foto salva em $targetPath');
    setState(() {});
  }

  Future<void> _captureEtiqueta() async {
    final etiqueta = _etiquetaValue();
    if (etiqueta.isEmpty) {
      _showMessage('Informe o numero da etiqueta antes de fotografar.');
      return;
    }
    await _captureAndSave('$etiqueta.jpg');
  }

  Future<void> _captureBem(int indice) async {
    final etiqueta = _etiquetaValue();
    if (etiqueta.isEmpty) {
      _showMessage('Informe o numero da etiqueta antes de fotografar.');
      return;
    }
    await _captureAndSave('${etiqueta}_$indice.jpg');
  }

  void _showMessage(String message) {
    if (!mounted) {
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Inventario Fotografico'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _etiquetaController,
              decoration: const InputDecoration(
                labelText: 'Numero da etiqueta',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _captureEtiqueta,
              child: const Text('Foto Etiqueta'),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => _captureBem(1),
              child: const Text('Foto Bem 1'),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => _captureBem(2),
              child: const Text('Foto Bem 2'),
            ),
            const SizedBox(height: 24),
            const Text(
              'As fotos sao salvas localmente em /inventario/<numero_da_etiqueta>.',
              style: TextStyle(color: Colors.black54),
            ),
          ],
        ),
      ),
    );
  }
}
