# Generated Code Do Not Modify
# package views.generic.address.shipping

class UpdateValidationView : ShippingAddressView {
    static [string] $jinterfaces = ' ValidationComponentInterface '

    [void] initFields_UpdateValidationView() {
    }
    [object] jinit_UpdateValidationView_1($transformInfoInterface_l) {
        $this.jinit_ShippingAddressView_1($transformInfoInterface_l)
        $this.initFields_UpdateValidationView()
        return $this
    }
    [object] isValid_0() {
        $this.streetAddress = [StreetAddress]::new().jinit_StreetAddress_1($this.getRequest_0())
        if (([JR]::eq($this.streetAddress.isValid_0(), $false))) {
            return $false
        }
        return $this.streetAddress.isValid_0()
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
        return ([ShippingAddressView]$this).getTransformInfoInterface_0()
        return $null
    }
}


