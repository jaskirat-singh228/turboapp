package com.turboapp.turbomodules

import android.util.Log
import com.facebook.react.bridge.ReactApplicationContext

class NativeLogger (reactContext: ReactApplicationContext): NativeLoggerSpec(reactContext){

    override fun getName(): String = NAME

    override fun log(message: String?) {
        Log.d(NAME, message ?: "")
    }

    override fun logWithLevel(message: String?, level: String?) {
        Log.d(NAME, message ?: "")
    }

    companion object {
        const val NAME = "NativeLogger"
    }

}