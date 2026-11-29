# Generated Code Do Not Modify
# package views.generic.address.billing

class NewValidationView : BillingAddressView {
    static [string] $jinterfaces = ' ValidationComponentInterface '

    [void] initFields_NewValidationView() {
    }
    [object] jinit_NewValidationView_1($transformInfoInterface_l) {
        $this.jinit_BillingAddressView_1($transformInfoInterface_l)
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
        return ([BillingAddressView]$this).getTransformInfoInterface_0()
        return $null
    }
}


