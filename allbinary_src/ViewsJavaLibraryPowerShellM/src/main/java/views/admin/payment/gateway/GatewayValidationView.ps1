# Generated Code Do Not Modify
# package views.admin.payment.gateway

class GatewayValidationView : HttpStoreComponentView {
    static [string] $jinterfaces = ' ValidationComponentInterface '

    [void] initFields_GatewayValidationView() {
    }
    [object] jinit_GatewayValidationView_1($transformInfoInterface_l) {
        $this.jinit_HttpStoreComponentView_1($transformInfoInterface_l)
        $this.initFields_GatewayValidationView()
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
        return [GatewayView]::new().jinit_GatewayView_1($this.getTransformInfoInterface_0()).view_0()
        return $null
    }
    [object] getTransformInfoInterface_0() {
        return ([HttpStoreComponentView]$this).getTransformInfoInterface_0()
        return $null
    }
}


