import 'package:flutter/material.dart';
import 'rfi_reader_service.dart';

class RfiReaderScreen extends StatefulWidget {
  const RfiReaderScreen({super.key});

  @override
  State<RfiReaderScreen> createState() => _RfiReaderScreenState();
}

class _RfiReaderScreenState extends State<RfiReaderScreen> {
  final RfiReaderService _rfidService = RfiReaderService();
  final Set<String> _readTags = {}; // Используем Set для уникальных меток

  bool _isConnected = false;
  bool _isScanning = false;

  @override
  void initState() {
    super.initState();
    _connectReader();
  }

  void _connectReader() async {
    final connected = await _rfidService.connectReader();
    setState(() {
      _isConnected = connected;
    });
    if (connected) {
      _listenForTags();
    }
  }

  void _listenForTags() {
    _rfidService.tagStream.listen((epc) {
      setState(() {
        _readTags.add(epc);
      });

      // 2. Отображение Snackbar
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Новая метка получена: $epc'),
          duration: const Duration(milliseconds: 700), // Короткое время показа
          backgroundColor: Colors.indigo,
        ),
      );
    });
  }

  Future<void> _toggleScan(BuildContext ctx) async {
    if (!_isConnected) return;

    if (_isScanning) {
      await _rfidService.stopScan();
      setState(() {
        _isScanning = false;
      });
    } else {
      _readTags.clear(); // Очищаем список перед новым сканированием
      await _rfidService.startScan(ctx);
      setState(() {
        _isScanning = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('UHF RFID Reader'),
        backgroundColor: _isConnected ? Colors.green : Colors.red,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _connectReader,
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            color: _isConnected ? Colors.green[100] : Colors.red[100],
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Статус: ${_isConnected ? "Подключено" : "Отключено"}',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                Text('Меток: ${_readTags.length}'),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: _readTags.length,
              itemBuilder: (context, index) {
                return ListTile(title: Text(_readTags.elementAt(index)));
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          await _toggleScan(context);
        },
        label: Text(_isScanning ? 'ОСТАНОВИТЬ' : 'СКАНИРОВАТЬ'),
        icon: Icon(_isScanning ? Icons.stop : Icons.play_arrow),
        backgroundColor: _isConnected
            ? (_isScanning ? Colors.red : Colors.blue)
            : Colors.grey,
      ),
    );
  }
}
