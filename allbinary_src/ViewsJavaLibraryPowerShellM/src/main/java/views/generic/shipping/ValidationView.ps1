# Generated Code Do Not Modify
# package views.generic.shipping

class ValidationView : ShippingMethodsView {
    static [string] $jinterfaces = ' ValidationComponentInterface '

    [void] initFields_ValidationView() {
    }
    [object] jinit_ValidationView_1($transformInfoInterface_l) {
        $this.jinit_ShippingMethodsView_1($transformInfoInterface_l)
        $this.initFields_ValidationView()
        return $this
    }
    [object] isValid_0() {
        return $true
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
    [object] validationInfo_0() {
        return [MESSAGES]::CONTACTADMIN
        return $null
    }
    [object] getTransformInfoInterface_0() {
        return ([ShippingMethodsView]$this).getTransformInfoInterface_0()
        return $null
    }
}


