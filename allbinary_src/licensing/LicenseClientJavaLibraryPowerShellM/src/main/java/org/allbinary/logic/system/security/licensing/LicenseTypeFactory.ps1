# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing

class LicenseTypeFactory : JObject {
    [object] $UNKNOWN = $null
    [object] $DEMO = $null
    [object] $NORMAL = $null
    static [object] $instance = $null

    static LicenseTypeFactory() {
        [LicenseTypeFactory]::instance = [LicenseTypeFactory]::new().jinit_LicenseTypeFactory_0()
    }

    [void] initFields_LicenseTypeFactory() {
        $this.UNKNOWN = [LicenseType]::new().jinit_LicenseType_1([CommonStrings]::getInstance_0().UNKNOWN)
        $this.DEMO = [LicenseType]::new().jinit_LicenseType_1('Demo')
        $this.NORMAL = [LicenseType]::new().jinit_LicenseType_1('Normal')
    }

    [object] jinit_LicenseTypeFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_LicenseTypeFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [LicenseTypeFactory]::instance
        return $null
    }
    [object] getInstance_1($name) {
        if (($this.DEMO.getName_0().compareTo_1($name) -eq 0)) {
            return $this.DEMO
        } elseif (($this.NORMAL.getName_0().compareTo_1($name) -eq 0)) {
            return $this.NORMAL
        }
        return $this.UNKNOWN
        return $null
    }
}


