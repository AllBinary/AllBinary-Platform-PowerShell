# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing

class LicenseStrings : JObject {
    [object] $LOCKED = $null
    static [object] $instance = $null

    static LicenseStrings() {
        [LicenseStrings]::instance = [LicenseStrings]::new().jinit_LicenseStrings_0()
    }

    [void] initFields_LicenseStrings() {
        $this.LOCKED = 'Demo Locked Feature'
    }

    [object] jinit_LicenseStrings_0() {
        $this.jinit_JObject_0()
        $this.initFields_LicenseStrings()
        return $this
    }
    static [object] getInstance_0() {
        return [LicenseStrings]::instance
        return $null
    }
}


