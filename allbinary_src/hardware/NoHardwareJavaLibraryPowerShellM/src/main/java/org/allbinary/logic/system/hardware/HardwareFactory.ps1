# Generated Code Do Not Modify
# package org.allbinary.logic.system.hardware

class HardwareFactory : JObject {
    [object] $SINGLETON = $null
    static [object] $instance = $null

    static HardwareFactory() {
        [HardwareFactory]::instance = [HardwareFactory]::new().jinit_HardwareFactory_0()
    }

    [void] initFields_HardwareFactory() {
        $this.SINGLETON = [NoHardware]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [HardwareFactory]::instance
        return $null
    }
    [object] jinit_HardwareFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_HardwareFactory()
        return $this
    }
    [object] getInstance_1($os) {
        try {
            return $this.SINGLETON
        } catch {
            $jcaughtN66929 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN66929, [Exception])) {
                $e = $jcaughtN66929
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN66929
            }
        }
        return $null
    }
}


