# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.types

class TenderType : JObject {
    [object] $name = $null

    [void] initFields_TenderType() {
    }
    [object] jinit_TenderType_1($name_l) {
        $this.jinit_JObject_0()
        $this.initFields_TenderType()
        $this.name = $name_l
        return $this
    }
    [object] isEqual_1($tenderType) {
        if (($this.toString_0().compareTo_1($tenderType.toString_0()) -eq 0)) {
            return $true
        } else {
            return $false
        }
        return $null
    }
    [object] toString_0() {
        return $this.name
        return $null
    }
}


