# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.shipping.modules

class PickUpShippingModuleView : PickUpShippingModule {
    static [string] $jinterfaces = ' DomNodeInterface '
    [object] $logUtil = $null

    [void] initFields_PickUpShippingModuleView() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_PickUpShippingModuleView_0() {
        $this.jinit_PickUpShippingModule_0()
        $this.initFields_PickUpShippingModuleView()
        return $this
    }
    [object] isValid_0() {
        return $null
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
    [object] toXmlDoc_0() {
        return $null
        return $null
    }
    [object] toXmlNode_1($document) {
        try {
            $shippingMethodNode = $document.createElement_1([ShippingMethodData]::NAME)
            $shippingMethodNode.appendChild_1([ModDomHelper]::createNameValueNodes_3($document, [ShippingMethodData]::NAME, $this.getName_0()))
            $shippingMethodNode.appendChild_1([ModDomHelper]::createNameValueNodes_3($document, [ShippingMethodData]::DESCRIPTION, $this.getDescription_0()))
            return $shippingMethodNode
        } catch {
            $jcaughtN69518 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69518, [Exception])) {
                $e = $jcaughtN69518
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'toXmlNode', $e)
            }
            return $null
            } else {
                throw $jcaughtN69518
            }
        }
        return $null
    }
    [object] validationInfo_0() {
        return $null
        return $null
    }
    [object] view_0() {
        return $null
        return $null
    }
}


