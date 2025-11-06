package com.example.rfi_reader

import android.content.Context
import android.os.SystemClock
import android.util.Log
import com.rfid.trans.ReaderHelp
import com.rfid.trans.TagCallback
import com.rfid.trans.ReadTag

class RfidSdkHandler(private val context: Context) {

    private val reader: ReaderHelp = ReaderHelp()
    private val TAG = "RfidSdkHandler"
    
    private var isConnectedFlag = false
    private var tagListener: ((epc: String) -> Unit)? = null
    
    // Implementation of TagCallback
    private val tagCallback = object : TagCallback {
        override fun tagCallback(tag: ReadTag) {
            val epc = tag.epcId
            Log.d(TAG, "EPC Received: $epc")
            tagListener?.invoke(epc)
        }

        override fun StopReadCallBack() {
            Log.d(TAG, "Inventory stopped by SDK callback.")
        }
    }

    fun connect(): Boolean {
        try {
            // Power on
            Log.d(TAG, "Powering on UHF module...")
            reader.PowerControll(null, true)
            SystemClock.sleep(1500)

            // Connect to serial port
            Log.d(TAG, "Connecting to /dev/ttyHSL0...")
            val result = reader.Connect("/dev/ttyHSL0", 115200, 1) // 0 = success
            
            if (result == 0) {
                // Set callback
                reader.SetCallBack(tagCallback)
                
                // Set inventory parameters
                val param = reader.GetInventoryPatameter()
                param?.let {
                    it.IvtType = 0  // EPC mode
                    it.Session = 0
                    it.QValue = 4
                    it.ScanTime = 20 // 20 * 100ms = 2 seconds max scan time
                    reader.SetInventoryPatameter(it)
                }
                
                isConnectedFlag = true
                Log.d(TAG, "Successfully connected! Callback set.")
                return true
            } else {
                Log.e(TAG, "Connection failed! Error code: $result")
                isConnectedFlag = false
                return false
            }
        } catch (e: Exception) {
            Log.e(TAG, "Exception during connection", e)
            isConnectedFlag = false
            return false
        }
    }

    fun startInventory() {
        if (!isConnectedFlag) {
            Log.e(TAG, "Cannot start scan - not connected!")
            return
        }
        
        try {
            Log.d(TAG, "Starting tag scan (StartRead)...")
            val result = reader.StartRead()
            
            if (result == 0) {
                Log.d(TAG, "Scan started successfully")
            } else {
                Log.e(TAG, "Failed to start scan! Error code: $result")
            }
        } catch (e: Exception) {
            Log.e(TAG, "Exception during startInventory", e)
        }
    }

    fun stopInventory() {
        try {
            Log.d(TAG, "Stopping tag scan (StopRead)...")
            reader.StopRead()
            Log.d(TAG, "Scan stopped")
        } catch (e: Exception) {
            Log.e(TAG, "Exception during stopInventory", e)
        }
    }
    
    fun disconnect() {
        try {
            stopInventory()
            SystemClock.sleep(500)
            
            Log.d(TAG, "Disconnecting from reader...")
            reader.DisConnect()
            
            Log.d(TAG, "Powering off UHF module...")
            reader.PowerControll(null, false)
            
            isConnectedFlag = false
            Log.d(TAG, "Disconnected successfully")
        } catch (e: Exception) {
            Log.e(TAG, "Exception during disconnect", e)
        }
    }
    
    fun isConnected(): Boolean {
        return isConnectedFlag
    }
    
    fun setTagListener(listener: (epc: String) -> Unit) {
        this.tagListener = listener
        Log.d(TAG, "Tag listener registered")
    }

    fun removeTagListener() {
        this.tagListener = null
        Log.d(TAG, "Tag listener removed")
    }
}
