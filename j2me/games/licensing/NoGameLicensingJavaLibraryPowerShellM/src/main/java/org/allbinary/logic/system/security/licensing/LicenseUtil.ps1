# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing

class LicenseUtil : JObject {
    static [object] $instance = $null

    static LicenseUtil() {
        [LicenseUtil]::instance = [LicenseUtil]::new().jinit_LicenseUtil_0()
    }

    [void] initFields_LicenseUtil() {
    }

    [object] jinit_LicenseUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_LicenseUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [LicenseUtil]::instance
        return $null
    }
    [void] init_0() {
    }
    [object] isRunning_0() {
        return $false
        return $null
    }
    [void] setRunning_1($running) {
    }
    [object] shouldWait_1($commandListener) {
        return $this.isRunning_0()
        return $null
    }
}


