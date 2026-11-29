# Generated Code Do Not Modify
# package org.allbinary.emulator.swt

class SWTProcessorUtil : JObject {
    [object] $swtProcessor = $null
    static [object] $instance = $null

    static SWTProcessorUtil() {
        [SWTProcessorUtil]::instance = [SWTProcessorUtil]::new().jinit_SWTProcessorUtil_0()
    }

    [void] initFields_SWTProcessorUtil() {
        $this.swtProcessor = [SWTProcessor]::getInstance_0()
    }

    [object] jinit_SWTProcessorUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_SWTProcessorUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [SWTProcessorUtil]::instance
        return $null
    }
}


