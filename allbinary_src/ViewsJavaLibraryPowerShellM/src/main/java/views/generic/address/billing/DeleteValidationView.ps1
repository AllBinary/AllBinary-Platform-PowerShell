# Generated Code Do Not Modify
# package views.generic.address.billing

class DeleteValidationView : BillingAddressView {
    static [string] $jinterfaces = ' ValidationComponentInterface '
    [object] $value = $null

    [void] initFields_DeleteValidationView() {
    }
    [object] jinit_DeleteValidationView_1($transformInfoInterface_l) {
        $this.jinit_BillingAddressView_1($transformInfoInterface_l)
        $this.initFields_DeleteValidationView()
        $httpTransformInfoInterface = $this.getTransformInfoInterface_0()
        $this.value = $httpTransformInfoInterface.getPageContext_0().getRequest_0().getParameter_1([StreetAddressData]::ID)
        return $this
    }
    [object] isValid_0() {
        if ((-not [JR]::isNull($this.getWeblisketSession_0().getUserName_0()))) {
            return $false
        }
        $billingAddressesEntity = [BillingAddressesEntity]::new().jinit_BillingAddressesEntity_1($this.getWeblisketSession_0().getUserName_0())
        $this.streetAddress = $billingAddressesEntity.get_1($this.value)
        if (([JR]::isNull($this.streetAddress))) {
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
        return ([BillingAddressView]$this).getTransformInfoInterface_0()
        return $null
    }
}


