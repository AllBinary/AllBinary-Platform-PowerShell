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
        $stringBuffer.append_1('Memory: Free: ')
        $stringBuffer.appendlong_1([Runtime]::getRuntime_0().freeMemory_0())
        $stringBuffer.append_1(' Max: ')
        $stringBuffer.appendlong_1([Runtime]::getRuntime_0().maxMemory_0())
        $stringBuffer.append_1(' Total: ')
        $stringBuffer.appendlong_1([Runtime]::getRuntime_0().totalMemory_0())
        return $stringBuffer.toString_0()
        return $null
    }
}


