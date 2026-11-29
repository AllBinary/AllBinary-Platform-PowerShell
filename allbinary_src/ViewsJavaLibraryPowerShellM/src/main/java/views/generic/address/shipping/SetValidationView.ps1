# Generated Code Do Not Modify
# package views.generic.address.shipping

class SetValidationView : ShippingAddressView {
    static [string] $jinterfaces = ' ValidationComponentInterface '

    [void] initFields_SetValidationView() {
    }
    [object] jinit_SetValidationView_1($transformInfoInterface_l) {
        $this.jinit_ShippingAddressView_1($transformInfoInterface_l)
        $this.initFields_SetValidationView()
        return $this
    }
    [object] isValid_0() {
        return $true
        return $null
    }
    [object] validationInfo_0() {
        return [MESSAGES]::CONTACTADMIN
        return $null
    }
    [object] toValidationInfoDoc_0() {
        return $null
        return $null
    }
    [object] toValidationInfoNode_1($document) {
        return $null
        return $null
    }
    [object] getTransformInfoInterface_0() {
        return ([ShippingAddressView]$this).getTransformInfoInterface_0()
        return $null
    }
}


