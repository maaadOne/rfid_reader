package com.example.rfi_reader

import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.common.EventChannel

class MainActivity : FlutterActivity() {
    
    private val CHANNEL = "com.yourapp.rfid/methods"
    private val EVENT_CHANNEL = "com.yourapp.rfid/events"
    
    private lateinit var rfidHandler: RfidSdkHandler
    private var eventSink: EventChannel.EventSink? = null

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        
        rfidHandler = RfidSdkHandler(this)

        // Настройка MethodChannel (для команд)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler {
            call, result ->
            
            when (call.method) {
                "connectReader" -> {
                    val success = rfidHandler.connect() 
                    result.success(success)
                }
                "startScan" -> {
                    rfidHandler.startInventory() 
                    result.success(null)
                }
                "stopScan" -> {
                    rfidHandler.stopInventory()
                    result.success(null)
                }
                else -> {
                    result.notImplemented()
                }
            }
        }
        
        // Настройка EventChannel (для потока меток)
        EventChannel(flutterEngine.dartExecutor.binaryMessenger, EVENT_CHANNEL).setStreamHandler(
            object : EventChannel.StreamHandler {
                override fun onListen(arguments: Any?, events: EventChannel.EventSink?) {
                    eventSink = events 
                    // Регистрируем наш EventSink для отправки данных
                    rfidHandler.setTagListener { epc ->
                        eventSink?.success(epc)
                    }
                }

                override fun onCancel(arguments: Any?) {
                    eventSink = null
                    rfidHandler.removeTagListener()
                }
            }
        )
    }
}
