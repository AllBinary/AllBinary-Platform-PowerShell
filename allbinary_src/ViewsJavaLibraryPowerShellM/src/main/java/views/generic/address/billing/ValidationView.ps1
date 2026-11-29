# Generated Code Do Not Modify
# package views.generic.address.billing

class ValidationView : BillingAddressesView {
    static [string] $jinterfaces = ' ValidationComponentInterface '

    [void] initFields_ValidationView() {
    }
    [object] jinit_ValidationView_1($transformInfoInterface_l) {
        $this.jinit_BillingAddressesView_1($transformInfoInterface_l)
        $this.initFields_ValidationView()
        return $this
    }
    [object] isValid_0() {
        $billingAddressesEntity = [BillingAddressesEntity]::new().jinit_BillingAddressesEntity_1($this.getWeblisketSession_0().getUserName_0())
        $this.streetAddresses = $billingAddressesEntity.get_0()
        if (([JR]::isNull($this.streetAddresses))) {
            return $false
        }
        if (($this.streetAddresses.size_0() -lt 1)) {
            return $false
        }
        return $true
        return $null
    }
    [object] validationInfo_0() {
        return 'No Billing Addresses to display.<br />'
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
        return ([BillingAddressesView]$this).getTransformInfoInterface_0()
        return $null
    }
}


