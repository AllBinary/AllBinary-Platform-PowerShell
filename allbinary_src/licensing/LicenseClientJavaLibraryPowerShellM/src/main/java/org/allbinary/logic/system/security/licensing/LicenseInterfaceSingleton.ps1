# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing

class LicenseInterfaceSingleton : JObject {
    static [object] $licenseInterface = $null

    static LicenseInterfaceSingleton() {
        [LicenseInterfaceSingleton]::licenseInterface = [AbeNoLicense]::getInstance_0()
    }

    [void] initFields_LicenseInterfaceSingleton() {
    }

    [object] jinit_LicenseInterfaceSingleton_0() {
        $this.jinit_JObject_0()
        $this.initFields_LicenseInterfaceSingleton()
        return $this
    }
    static [object] getInstance_0() {
        return [LicenseInterfaceSingleton]::licenseInterface
        return $null
    }
    static [void] init_1($licenseInterface_l) {
        if ((-not [JR]::isNull($licenseInterface_l))) {
            [LicenseInterfaceSingleton]::licenseInterface = $licenseInterface_l
        }
    }
}


