# Generated Code Do Not Modify
# package views.generic.address.shipping

class UpdateTaxValidationView : ShippingAddressView {
    static [string] $jinterfaces = ' ValidationComponentInterface '

    [void] initFields_UpdateTaxValidationView() {
    }
    [object] jinit_UpdateTaxValidationView_1($transformInfoInterface_l) {
        $this.jinit_ShippingAddressView_1($transformInfoInterface_l)
        $this.initFields_UpdateTaxValidationView()
        return $this
    }
    [object] isValid_0() {
        $this.streetAddress = [StreetAddress]::new().jinit_StreetAddress_1($this.getRequest_0())
        $storeFrontInterface = [StoreFrontFactory]::getInstance_1($this.getTransformInfoInterface_0().getStoreName_0())
        if (([JR]::eq([TaxFactory]::getInstance_0().getInstance_2($this.abeClientInformation, $storeFrontInterface).isValid_2($this.streetAddress, $storeFrontInterface), $false))) {
            return $false
        }
        $billingAddressesEntity = [ShippingAddressesEntity]::new().jinit_ShippingAddressesEntity_1($this.getWeblisketSession_0().getUserName_0())
        $streetAddressList = $billingAddressesEntity.get_0()
        if (([JR]::isNull($streetAddressList))) {
            return $false
        }
        $count = 0
        $size = $streetAddressList.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $aStreetAddress = $streetAddressList.get_1($index)
            if (($aStreetAddress.getName_0().compareTo_1([ShippingAddressData]::TAX) -eq 0)) {
                $count++
            }
        }
        if (($count -ne 1)) {
            return $false
        }
        return $true
        return $null
    }
    [object] validationInfo_0() {
        return 'Unable to update tax location.'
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


