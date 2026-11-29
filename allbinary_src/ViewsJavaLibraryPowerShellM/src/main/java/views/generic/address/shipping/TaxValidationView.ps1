# Generated Code Do Not Modify
# package views.generic.address.shipping

class TaxValidationView : ShippingAddressView {
    static [string] $jinterfaces = ' ValidationComponentInterface '

    [void] initFields_TaxValidationView() {
    }
    [object] jinit_TaxValidationView_1($transformInfoInterface_l) {
        $this.jinit_ShippingAddressView_1($transformInfoInterface_l)
        $this.initFields_TaxValidationView()
        return $this
    }
    [object] isValid_0() {
        $billingAddressesEntity = [ShippingAddressesEntity]::new().jinit_ShippingAddressesEntity_1($this.getWeblisketSession_0().getUserName_0())
        $streetAddressList = $billingAddressesEntity.get_0()
        if (([JR]::isNull($streetAddressList))) {
            return $false
        }
        $size = $streetAddressList.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $aStreetAddress = $streetAddressList.get_1($index)
            if (($aStreetAddress.getName_0().compareTo_1([ShippingAddressData]::TAX) -eq 0)) {
                $this.streetAddress = $aStreetAddress
                return $true
            }
        }
        return $false
        return $null
    }
    [object] validationInfo_0() {
        return [StringUtil]::getInstance_0().EMPTY_STRING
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


