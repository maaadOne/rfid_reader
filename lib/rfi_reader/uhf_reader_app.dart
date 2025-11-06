// pubspec.yaml dependencies needed:
// dependencies:
//   flutter:
//     sdk: flutter

// main.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:async';

void main() {
  runApp(const UHFReaderApp());
}

class UHFReaderApp extends StatelessWidget {
  const UHFReaderApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'UHF RFID Reader',
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
      home: const UHFReaderScreen(),
    );
  }
}

class UHFReaderScreen extends StatefulWidget {
  const UHFReaderScreen({Key? key}) : super(key: key);

  @override
  State<UHFReaderScreen> createState() => _UHFReaderScreenState();
}

class _UHFReaderScreenState extends State<UHFReaderScreen> {
  static const platform = MethodChannel('com.yourapp.rfid/methods');
  static const eventChannel = EventChannel('com.yourapp.rfid/events');

  bool isConnected = false;
  bool isReading = false;
  List<TagData> tags = [];
  Map<String, TagData> uniqueTags = {};
  StreamSubscription? tagSubscription;
  String deviceInfo = '';

  @override
  void initState() {
    super.initState();
    _initializeReader();
    _setupTagStream();
  }

  @override
  void dispose() {
    tagSubscription?.cancel();
    _disconnectReader();
    super.dispose();
  }

  Future<void> _initializeReader() async {
    try {
      // Get device info
      deviceInfo = 'Android ${await _getAndroidVersion()}';
      setState(() {});

      // Connect to reader
      final connected = await platform.invokeMethod('connectReader');
      setState(() {
        isConnected = connected == true;
      });

      if (isConnected) {
        _showSnackBar('Connected to UHF Reader', Colors.green);
      } else {
        _showSnackBar('Failed to connect to reader', Colors.red);
      }
    } catch (e) {
      _showSnackBar('Failed to initialize: $e', Colors.red);
      debugPrint('Initialization error: $e');
    }
  }

  Future<String> _getAndroidVersion() async {
    try {
      // You can add a method to get Android version from native side
      return 'Device';
    } catch (e) {
      return 'Unknown';
    }
  }

  void _setupTagStream() {
    tagSubscription = eventChannel.receiveBroadcastStream().listen(
      (dynamic data) {
        if (data is String) {
          final tag = TagData(
            epc: data,
            rssi: 0, // SDK doesn't provide RSSI in your setup
            timestamp: _formatTime(DateTime.now()),
          );
          _addTag(tag);
        }
      },
      onError: (error) {
        _showSnackBar('Stream error: $error', Colors.red);
        debugPrint('Stream error: $error');
      },
    );
  }

  Future<void> _disconnectReader() async {
    try {
      if (isReading) {
        await platform.invokeMethod('stopScan');
      }
    } catch (e) {
      debugPrint('Error disconnecting: $e');
    }
  }

  Future<void> _startReading() async {
    if (!isConnected) {
      _showSnackBar('Please connect to reader first', Colors.orange);
      return;
    }

    try {
      // Clear previous tags
      setState(() {
        tags.clear();
        uniqueTags.clear();
      });

      // Start reading
      await platform.invokeMethod('startScan');

      setState(() {
        isReading = true;
      });
      _showSnackBar('Started reading tags', Colors.blue);
    } catch (e) {
      _showSnackBar('Failed to start reading: $e', Colors.red);
      debugPrint('Start reading error: $e');
    }
  }

  Future<void> _stopReading() async {
    try {
      await platform.invokeMethod('stopScan');

      setState(() {
        isReading = false;
      });
      _showSnackBar('Stopped reading tags', Colors.orange);
    } catch (e) {
      _showSnackBar('Failed to stop reading: $e', Colors.red);
      debugPrint('Stop reading error: $e');
    }
  }

  void _addTag(TagData tag) {
    setState(() {
      tags.insert(0, tag);
      uniqueTags[tag.epc] = tag;

      // Keep only last 100 tags in list
      if (tags.length > 100) {
        tags.removeLast();
      }
    });
  }

  void _clearTags() {
    setState(() {
      tags.clear();
      uniqueTags.clear();
    });
  }

  void _showSnackBar(String message, Color color) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: color,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  String _formatTime(DateTime time) {
    return '${time.hour.toString().padLeft(2, '0')}:'
        '${time.minute.toString().padLeft(2, '0')}:'
        '${time.second.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('UHF RFID Reader'), elevation: 2),
      body: Column(
        children: [
          _buildStatusCard(),
          _buildStatsCard(),
          _buildControlButtons(),
          Expanded(child: _buildTagsList()),
        ],
      ),
    );
  }

  Widget _buildStatusCard() {
    return Card(
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                Icon(
                  isConnected ? Icons.check_circle : Icons.cancel,
                  color: isConnected ? Colors.green : Colors.red,
                  size: 32,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        isConnected ? 'Connected' : 'Disconnected',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      if (deviceInfo.isNotEmpty)
                        Text(
                          deviceInfo,
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[600],
                          ),
                        ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: isReading ? Colors.green : Colors.grey[300],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    isReading ? 'READING' : 'IDLE',
                    style: TextStyle(
                      color: isReading ? Colors.white : Colors.black87,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatsCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Expanded(
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Text(
                      '${tags.length}',
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text('Total Reads', style: TextStyle(fontSize: 12)),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Text(
                      '${uniqueTags.length}',
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text('Unique Tags', style: TextStyle(fontSize: 12)),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildControlButtons() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Expanded(
            child: ElevatedButton.icon(
              onPressed: isConnected && !isReading ? _startReading : null,
              icon: const Icon(Icons.play_arrow),
              label: const Text('Start Reading'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 12),
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
                disabledBackgroundColor: Colors.grey[300],
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: ElevatedButton.icon(
              onPressed: isReading ? _stopReading : null,
              icon: const Icon(Icons.stop),
              label: const Text('Stop Reading'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 12),
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
                disabledBackgroundColor: Colors.grey[300],
              ),
            ),
          ),
          const SizedBox(width: 8),
          IconButton(
            onPressed: tags.isNotEmpty ? _clearTags : null,
            icon: const Icon(Icons.clear_all),
            tooltip: 'Clear Tags',
            style: IconButton.styleFrom(
              backgroundColor: tags.isNotEmpty
                  ? Colors.orange
                  : Colors.grey[300],
              foregroundColor: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTagsList() {
    if (tags.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.nfc, size: 64, color: Colors.grey[400]),
            const SizedBox(height: 16),
            Text(
              isReading ? 'Waiting for tags...' : 'Press Start to scan tags',
              style: TextStyle(fontSize: 16, color: Colors.grey[600]),
            ),
            if (!isConnected) ...[
              const SizedBox(height: 8),
              Text(
                'Reader not connected',
                style: TextStyle(fontSize: 14, color: Colors.red[400]),
              ),
            ],
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.only(bottom: 16),
      itemCount: tags.length,
      itemBuilder: (context, index) {
        final tag = tags[index];
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.blue,
              child: Text(
                '${index + 1}',
                style: const TextStyle(color: Colors.white, fontSize: 12),
              ),
            ),
            title: Text(
              tag.epc,
              style: const TextStyle(
                fontFamily: 'monospace',
                fontWeight: FontWeight.bold,
                fontSize: 13,
              ),
            ),
            subtitle: Text(
              'Time: ${tag.timestamp}',
              style: const TextStyle(fontSize: 12),
            ),
            trailing: Icon(Icons.nfc, color: Colors.blue[300]),
          ),
        );
      },
    );
  }
}

class TagData {
  final String epc;
  final int rssi;
  final String timestamp;

  TagData({required this.epc, required this.rssi, required this.timestamp});
}
