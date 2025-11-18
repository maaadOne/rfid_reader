package com.example.rfi_reader

import android.os.Build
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

        // Method Channel for commands
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler {
            call, result ->
            
            when (call.method) {
                "connectReader" -> {
                    try {
                        val success = rfidHandler.connect()
                        result.success(success)
                    } catch (e: Exception) {
                        result.error("CONNECT_ERROR", e.message, e.stackTraceToString())
                    }
                }
                "startScan" -> {
                    try {
                        rfidHandler.startInventory()
                        result.success(true)
                    } catch (e: Exception) {
                        result.error("START_ERROR", e.message, e.stackTraceToString())
                    }
                }
                "stopScan" -> {
                    try {
                        rfidHandler.stopInventory()
                        result.success(true)
                    } catch (e: Exception) {
                        result.error("STOP_ERROR", e.message, e.stackTraceToString())
                    }
                }
                "getDeviceInfo" -> {
                    val info = "Android ${Build.VERSION.RELEASE} (API ${Build.VERSION.SDK_INT})"
                    result.success(info)
                }
                "isConnected" -> {
                    result.success(rfidHandler.isConnected())
                }
                "setPower" -> {
                    try {
                        val power = call.argument<Int>("power") ?: 26
                        // Извлекаем опциональный флаг сохранения. По умолчанию: true (сохранять).
                        val saveConfig = call.argument<Boolean>("save") ?: true 
                        
                        val success = rfidHandler.setRfPower(power, saveConfig)
                        result.success(success)
                    } catch (e: Exception) {
                        result.error("POWER_ERROR", e.message, e.stackTraceToString())
                    }
                }
                "getPower" -> {
                    try {
                        // Вызываем новую функцию
                        val power = rfidHandler.getRfPower() 
                        if (power != null) {
                            result.success(power)
                        } else {
                            result.error("GET_POWER_FAILED", "Failed to retrieve RF power or device is not connected.", null)
                        }
                    } catch (e: Exception) {
                        result.error("GET_POWER_ERROR", e.message, e.stackTraceToString())
                    }
                }
                else -> {
                    result.notImplemented()
                }
            }
        }
        
        // Event Channel for tag stream
        EventChannel(flutterEngine.dartExecutor.binaryMessenger, EVENT_CHANNEL).setStreamHandler(
            object : EventChannel.StreamHandler {
                override fun onListen(arguments: Any?, events: EventChannel.EventSink?) {
                    eventSink = events
                    // Register EventSink to send data
                    rfidHandler.setTagListener { epc ->
                        runOnUiThread {
                            eventSink?.success(epc)
                        }
                    }
                }

                override fun onCancel(arguments: Any?) {
                    eventSink = null
                    rfidHandler.removeTagListener()
                }
            }
        )
    }
    
    override fun onDestroy() {
        try {
            rfidHandler.disconnect()
        } catch (e: Exception) {
            e.printStackTrace()
        }
        super.onDestroy()
    }
}
