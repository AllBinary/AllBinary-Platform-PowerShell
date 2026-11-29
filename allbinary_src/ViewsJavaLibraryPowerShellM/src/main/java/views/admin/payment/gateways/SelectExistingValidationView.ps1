# Generated Code Do Not Modify
# package views.admin.payment.gateways

class SelectExistingValidationView : HttpStoreComponentView {
    static [string] $jinterfaces = ' ValidationComponentInterface '

    [void] initFields_SelectExistingValidationView() {
    }
    [object] jinit_SelectExistingValidationView_1($transformInfoInterface_l) {
        $this.jinit_HttpStoreComponentView_1($transformInfoInterface_l)
        $this.initFields_SelectExistingValidationView()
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
        throw [JR]::throwable([Exception]::new().jinit_Exception_1('validationInfo'))
        return $null
    }
    [object] toXmlDoc_0() {
        return $null
        return $null
    }
    [object] toXmlNode_1($document) {
        return $null
        return $null
    }
    [object] view_0() {
        return [SelectExistingView]::new().jinit_SelectExistingView_1($this.getTransformInfoInterface_0()).view_0()
        return $null
    }
    [object] getTransformInfoInterface_0() {
        return ([HttpStoreComponentView]$this).getTransformInfoInterface_0()
        return $null
    }
}


