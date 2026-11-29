# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing

class StoreAppClientInformation : AbeClientInformation {
    static [string] $jinterfaces = ' LongArrayIdentifierInterface '
    [object] $longArrayIdentifier = $null

    [void] initFields_StoreAppClientInformation() {
    }
    [object] jinit_StoreAppClientInformation_5($name_l, $version_l, $specialName_l, $shortName_l, $longArrayIdentifier_l) {
        $this.jinit_AbeClientInformation_4($name_l, $version_l, $specialName_l, $shortName_l)
        $this.initFields_StoreAppClientInformation()
        $this.longArrayIdentifier = $longArrayIdentifier_l
        return $this
    }
    [object] getLongArrayIdentifier_0() {
        return $this.longArrayIdentifier
        return $null
    }
}


