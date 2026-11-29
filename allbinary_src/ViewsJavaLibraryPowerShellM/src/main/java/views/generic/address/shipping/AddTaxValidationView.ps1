# Generated Code Do Not Modify
# package views.generic.address.shipping

class AddTaxValidationView : ShippingAddressView {
    static [string] $jinterfaces = ' ValidationComponentInterface '
    [object] $logUtil = $null

    [void] initFields_AddTaxValidationView() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_AddTaxValidationView_1($transformInfoInterface_l) {
        $this.jinit_ShippingAddressView_1($transformInfoInterface_l)
        $this.initFields_AddTaxValidationView()
        return $this
    }
    [object] isValid_0() {
        try {
            $this.streetAddress = [StreetAddress]::new().jinit_StreetAddress_1($this.getRequest_0())
            $storeFrontInterface = [StoreFrontFactory]::getInstance_1($this.getTransformInfoInterface_0().getStoreName_0())
            $taxInterface = [TaxFactory]::getInstance_0().getInstance_2($this.abeClientInformation, $storeFrontInterface)
            if (([JR]::isNull($taxInterface))) {
                return $false
            }
            if (([JR]::eq($taxInterface.isValid_2($this.streetAddress, $storeFrontInterface), $false))) {
                return $false
            }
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
                    return $false
                }
            }
            return $true
        } catch {
            $jcaughtN75151 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN75151, [Exception])) {
                $e = $jcaughtN75151
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to validate', $this, $this.commonStrings.IS_VALID, $e)
            }
            return $false
            } else {
                throw $jcaughtN75151
            }
        }
        return $null
    }
    [object] validationInfo_0() {
        try {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $storeFrontInterface = [StoreFrontFactory]::getInstance_1($this.getTransformInfoInterface_0().getStoreName_0())
            $taxInterface = [TaxFactory]::getInstance_0().getInstance_2($this.abeClientInformation, $storeFrontInterface)
            if (([JR]::isNull($taxInterface))) {
                $stringBuffer.append_1('Unable to Load Tax Component<br/>')
            } else {
                if (([JR]::eq($taxInterface.isValid_2($this.streetAddress, $storeFrontInterface), $false))) {
                    $stringBuffer.append_1('Unable to validate address with Tax Component<br/>')
                }
            }
            $billingAddressesEntity = [ShippingAddressesEntity]::new().jinit_ShippingAddressesEntity_1($this.getWeblisketSession_0().getUserName_0())
            $streetAddressList = $billingAddressesEntity.get_0()
            $size = $streetAddressList.size_0()
            $index = 0
            for (; ($index -lt $size); $index++) {
                $aStreetAddress = $streetAddressList.get_1($index)
                if (($aStreetAddress.getName_0().compareTo_1([ShippingAddressData]::TAX) -eq 0)) {
                    $stringBuffer.append_1('Not a valid tax location<br/>')
                }
            }
            return $stringBuffer.toString_0()
        } catch {
            $jcaughtN76141 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN76141, [Exception])) {
                $e = $jcaughtN76141
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to create validateInfo', $this, 'validationInfo()', $e)
            }
            return 'Error Creating ValidationInfo'
            } else {
                throw $jcaughtN76141
            }
        }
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


