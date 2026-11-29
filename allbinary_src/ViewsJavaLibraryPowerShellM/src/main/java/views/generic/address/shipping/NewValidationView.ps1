# Generated Code Do Not Modify
# package views.generic.address.shipping

class NewValidationView : ShippingAddressView {
    static [string] $jinterfaces = ' ValidationComponentInterface '

    [void] initFields_NewValidationView() {
    }
    [object] jinit_NewValidationView_1($transformInfoInterface_l) {
        $this.jinit_ShippingAddressView_1($transformInfoInterface_l)
        $this.initFields_NewValidationView()
        return $this
    }
    [object] isValid_0() {
        $this.streetAddress = [StreetAddress]::new().jinit_StreetAddress_0()
        return $true
        return $null
    }
    [object] validationInfo_0() {
        return 'Please contact the administrator.'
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


