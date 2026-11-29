# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.template.customizer.includes.globals

class GlobalsValidation : Validation {
    static [string] $jinterfaces = ' DomNodeInterface '
    [object] $logUtil = $null
    [object] $storeFrontInterface = $null

    [void] initFields_GlobalsValidation() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_GlobalsValidation_1([string]$storeName) {
        $this.jinit_Validation_0()
        $this.initFields_GlobalsValidation()
        $this.storeFrontInterface = [StoreFrontFactory]::getInstance_1($storeName)
        return $this
    }
    [object] jinit_GlobalsValidation_1([object]$document) {
        $this.jinit_Validation_0()
        $this.initFields_GlobalsValidation()
        throw [JR]::throwable([Exception]::new().jinit_Exception_1([CommonStrings]::getInstance_0().NOT_IMPLEMENTED))
        return $this
    }
    [object] isValid_0() {
        try {
            $valid = $true
            return $valid
        } catch {
            $jcaughtN70670 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70670, [Exception])) {
                $e = $jcaughtN70670
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4('Failed to validate form', $this, $this.commonStrings.IS_VALID, $e)
            }
            return $false
            } else {
                throw $jcaughtN70670
            }
        }
        return $null
    }
    [object] validationInfo_0() {
        try {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            return $stringBuffer.toString_0()
        } catch {
            $jcaughtN70947 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70947, [Exception])) {
                $e = $jcaughtN70947
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4('Failed to generate validation error info', $this, 'validationInfo()', $e)
            }
            return 'Error Validating Form'
            } else {
                throw $jcaughtN70947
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
    [object] toXmlNode_1($document) {
        $node = $document.createElement_1([GlobalsData]::NAME)
        $node.appendChild_1([StoreFrontView]::new().jinit_StoreFrontView_1($this.storeFrontInterface).toXmlNode_1($document))
        return $node
        return $null
    }
}


