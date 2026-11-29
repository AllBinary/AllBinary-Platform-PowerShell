# Generated Code Do Not Modify
# package org.allbinary.logic.system.os

class SystemProperties : JObject {
    static [object] $instance = $null

    static SystemProperties() {
        [SystemProperties]::instance = [SystemProperties]::new().jinit_SystemProperties_0()
    }

    [void] initFields_SystemProperties() {
    }
    static [object] getInstance_0() {
        return [SystemProperties]::instance
        return $null
    }
    [object] jinit_SystemProperties_0() {
        $this.jinit_JObject_0()
        $this.initFields_SystemProperties()
        return $this
    }
    [object] getName_0() {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    [object] getArch_0() {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    [object] getVersion_0() {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    [object] getUserHomePath_0() {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
}


