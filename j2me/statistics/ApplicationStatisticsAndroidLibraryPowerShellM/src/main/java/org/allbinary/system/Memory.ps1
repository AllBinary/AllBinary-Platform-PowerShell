# Generated Code Do Not Modify
# package org.allbinary.system

class Memory : JObject {

    [void] initFields_Memory() {
    }

    [object] jinit_Memory_0() {
        $this.jinit_JObject_0()
        $this.initFields_Memory()
        return $this
    }
    static [object] getInfo_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $maxUtilizedMemoryAvailable = [Runtime]::getRuntime_0().maxMemory_0()
        $memoryUsed = [Runtime]::getRuntime_0().totalMemory_0()
        $stringBuffer.append_1('APK Memory: Available: ')
        $stringBuffer.appendlong_1($maxUtilizedMemoryAvailable)
        $stringBuffer.append_1('/')
        $stringBuffer.appendlong_1([Runtime]::getRuntime_0().maxMemory_0())
        $stringBuffer.append_1(' Used: ')
        $stringBuffer.appendlong_1($memoryUsed)
        $stringBuffer.append_1(' Free: ')
        $stringBuffer.appendlong_1([JR]::i64($maxUtilizedMemoryAvailable - $memoryUsed))
        $stringBuffer.append_1('/')
        $stringBuffer.appendlong_1([JR]::i64([Runtime]::getRuntime_0().maxMemory_0() - $memoryUsed))
        return $stringBuffer.toString_0()
        return $null
    }
}


