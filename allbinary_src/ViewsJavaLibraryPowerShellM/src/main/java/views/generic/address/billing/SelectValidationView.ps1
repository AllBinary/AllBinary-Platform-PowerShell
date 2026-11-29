# Generated Code Do Not Modify
# package views.generic.address.billing

class SelectValidationView : BillingAddressView {
    static [string] $jinterfaces = ' ValidationComponentInterface '

    [void] initFields_SelectValidationView() {
    }
    [object] jinit_SelectValidationView_1($transformInfoInterface_l) {
        $this.jinit_BillingAddressView_1($transformInfoInterface_l)
        $this.initFields_SelectValidationView()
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
        return ([BillingAddressView]$this).getTransformInfoInterface_0()
        return $null
    }
}


