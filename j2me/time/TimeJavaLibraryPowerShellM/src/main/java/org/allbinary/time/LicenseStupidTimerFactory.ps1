# Generated Code Do Not Modify
# package org.allbinary.time

class LicenseStupidTimerFactory : JObject {
    static [object] $instance = $null

    static LicenseStupidTimerFactory() {
        [LicenseStupidTimerFactory]::instance = [StupidTimer]::new().jinit_StupidTimer_0()
    }

    [void] initFields_LicenseStupidTimerFactory() {
    }

    [object] jinit_LicenseStupidTimerFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_LicenseStupidTimerFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [LicenseStupidTimerFactory]::instance
        return $null
    }
}


