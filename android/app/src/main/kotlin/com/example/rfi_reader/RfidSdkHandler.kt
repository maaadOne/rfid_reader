package com.example.rfi_reader

// --- СТАНДАРТНЫЕ ANDROID ИМПОРТЫ ---
import android.content.Context
import android.os.SystemClock
import android.util.Log

// --- ИМПОРТЫ ИЗ ВАШЕГО SDK (ЕСЛИ ОНИ ВЕРНЫ) ---
import com.rfid.trans.ReaderHelp 
import com.rfid.trans.TagCallback 
import com.rfid.trans.ReadTag     

class RfidSdkHandler(private val context: Context) {

    private val reader: ReaderHelp = ReaderHelp()
    private val TAG = "RfidSdkHandler"

    private var tagListener: ((epc: String) -> Unit)? = null
    
    // Имплементация TagCallback
    private val tagCallback = object : TagCallback {
        override fun tagCallback(tag: ReadTag) { 
            tagListener?.invoke(tag.epcId) 
            Log.d(TAG, "EPC Received: ${tag.epcId}")
        }

        override fun StopReadCallBack() {
            Log.d(TAG, "Inventory stopped by SDK callback.")
        }
    }

    fun connect(): Boolean {
        // Включение питания
        reader.PowerControll(null, true)
        SystemClock.sleep(1500) 

        // Подключение
        val result = reader.Connect("/dev/ttyHSL0", 115200, 1) // 0 - success
        
        if (result == 0) {
            // Установка CallBack
            reader.SetCallBack(tagCallback)
            Log.d(TAG, "SDK: Подключение успешно! Callback установлен.")
            return true
        } else {
            Log.e(TAG, "SDK: Ошибка подключения! Код: $result")
            return false
        }
    }

    fun startInventory() {
        Log.d(TAG, "SDK: Начало сканирования меток (StartRead)...")
        val result = reader.StartRead() 
        
        if (result != 0) {
            Log.e(TAG, "Ошибка запуска сканирования! Код: $result")
        }
    }

    fun stopInventory() {
        Log.d(TAG, "SDK: Остановка сканирования меток (StopRead)...")
        reader.StopRead() 
    }
    
    fun setTagListener(listener: (epc: String) -> Unit) {
        this.tagListener = listener
    }

    fun removeTagListener() {
        this.tagListener = null
    }
}
