import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

const String _CHANNEL_NAME = 'com.yourapp.rfid/methods';
const String _EVENT_NAME = 'com.yourapp.rfid/events';

class RfiReaderService {
  final MethodChannel _methodChannel = const MethodChannel(_CHANNEL_NAME);
  final EventChannel _eventChannel = const EventChannel(_EVENT_NAME);

  Stream<String>? _tagStream;

  Future<bool> connectReader() async {
    try {
      final bool? result = await _methodChannel.invokeMethod('connectReader');
      return result ?? false;
    } on PlatformException catch (e) {
      print("Ошибка подключения: ${e.message}");
      return false;
    }
  }

  Future<void> startScan(ctx) async {
    try {
      await _methodChannel.invokeMethod('startScan');
    } on PlatformException catch (e) {
      print("Ошибка запуска сканирования: ${e.message}");
      // 2. Отображение Snackbar
      ScaffoldMessenger.of(ctx).showSnackBar(
        SnackBar(
          content: Text('Ошибка запуска сканирования: ${e.message}'),
          duration: const Duration(milliseconds: 700), // Короткое время показа
          backgroundColor: Colors.indigo,
        ),
      );
    }
  }

  Future<void> stopScan() async {
    try {
      await _methodChannel.invokeMethod('stopScan');
    } on PlatformException catch (e) {
      print("Ошибка остановки сканирования: ${e.message}");
    }
  }

  Stream<String> get tagStream {
    _tagStream ??= _eventChannel
        .receiveBroadcastStream()
        .map((tagData) => tagData.toString())
        .handleError((error) {
          print('Ошибка в потоке меток: $error');
        });
    return _tagStream!;
  }
}
