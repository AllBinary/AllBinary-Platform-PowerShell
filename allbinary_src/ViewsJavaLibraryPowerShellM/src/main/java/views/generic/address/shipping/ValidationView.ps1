# Generated Code Do Not Modify
# package views.generic.address.shipping

class ValidationView : ShippingAddressesView {
    static [string] $jinterfaces = ' ValidationComponentInterface '

    [void] initFields_ValidationView() {
    }
    [object] jinit_ValidationView_1($transformInfoInterface_l) {
        $this.jinit_ShippingAddressesView_1($transformInfoInterface_l)
        $this.initFields_ValidationView()
        return $this
    }
    [object] isValid_0() {
        $billingAddressesEntity = [ShippingAddressesEntity]::new().jinit_ShippingAddressesEntity_1($this.getWeblisketSession_0().getUserName_0())
        $this.streetAddressList = $billingAddressesEntity.get_0()
        if (([JR]::isNull($this.streetAddressList))) {
            return $false
        }
        $size = $this.streetAddressList.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $streetAddress = $this.streetAddressList.get_1($index)
            if (([JR]::eq($streetAddress.isValid_0(), $false))) {
                $this.streetAddressList.remove_1($streetAddress)
            }
        }
        if (($this.streetAddressList.size_0() -lt 1)) {
            return $false
        }
        return $true
        return $null
    }
    [object] validationInfo_0() {
        return 'No Shipping Addresses to display.<br />'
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
        return ([ShippingAddressesView]$this).getTransformInfoInterface_0()
        return $null
    }
}


