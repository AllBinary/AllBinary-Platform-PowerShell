# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.shipping.modules

class BasicWeightShippingModuleView : BasicWeightShippingModule {
    static [string] $jinterfaces = ' DomNodeInterface '
    [object] $logUtil = $null

    [void] initFields_BasicWeightShippingModuleView() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_BasicWeightShippingModuleView_0() {
        $this.jinit_BasicWeightShippingModule_0()
        $this.initFields_BasicWeightShippingModuleView()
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
    [object] validationInfo_0() {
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
            $jcaughtN69593 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69593, [Exception])) {
                $e = $jcaughtN69593
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'toXmlNode', $e)
            }
            return $null
            } else {
                throw $jcaughtN69593
            }
        }
        return $null
    }
    [object] toXmlDoc_0() {
        try {
            $document = [DomDocumentHelper]::create_0()
            return $document
        } catch {
            $jcaughtN70046 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70046, [Exception])) {
                $e = $jcaughtN70046
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'toXmlDoc', $e)
            }
            return $null
            } else {
                throw $jcaughtN70046
            }
        }
        return $null
    }
    [object] view_0() {
        try {
            return $this.commonStrings.NOT_IMPLEMENTED
        } catch {
            $jcaughtN70310 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70310, [Exception])) {
                $e = $jcaughtN70310
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'view', $e)
            }
            return $null
            } else {
                throw $jcaughtN70310
            }
        }
        return $null
    }
}


