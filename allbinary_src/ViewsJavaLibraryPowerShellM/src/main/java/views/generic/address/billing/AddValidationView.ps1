# Generated Code Do Not Modify
# package views.generic.address.billing

class AddValidationView : BillingAddressView {
    static [string] $jinterfaces = ' ValidationComponentInterface '

    [void] initFields_AddValidationView() {
    }
    [object] jinit_AddValidationView_1($transformInfoInterface_l) {
        $this.jinit_BillingAddressView_1($transformInfoInterface_l)
        $this.initFields_AddValidationView()
        return $this
    }
    [object] isValid_0() {
        $this.streetAddress = [StreetAddress]::new().jinit_StreetAddress_1($this.getRequest_0())
        if (([JR]::eq($this.streetAddress.isValid_0(), $false))) {
            return $false
        }
        return $true
        return $null
    }
    [object] validationInfo_0() {
        return $this.streetAddress.validationInfo_0()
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


