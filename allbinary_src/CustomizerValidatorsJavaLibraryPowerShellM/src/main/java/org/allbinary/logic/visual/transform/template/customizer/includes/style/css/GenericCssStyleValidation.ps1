# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.template.customizer.includes.style.css

class GenericCssStyleValidation : Validation {
    static [string] $jinterfaces = ' DomNodeInterface '
    [object] $logUtil = $null

    [void] initFields_GenericCssStyleValidation() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_GenericCssStyleValidation_0() {
        $this.jinit_Validation_0()
        $this.initFields_GenericCssStyleValidation()
        return $this
    }
    [object] jinit_GenericCssStyleValidation_1([object]$document) {
        $this.jinit_Validation_0()
        $this.initFields_GenericCssStyleValidation()
        $nodeList = $document.getElementsByTagName_1([StylesData]::getInstance_0().NAME)
        return $this
    }
    [object] jinit_GenericCssStyleValidation_1([object]$hashMap) {
        $this.jinit_Validation_0()
        $this.initFields_GenericCssStyleValidation()
        $this.getFormData_1($hashMap)
        return $this
    }
    [void] getFormData_1($hashMap) {
    }
    [object] isValid_0() {
        try {
            $isValid = $true
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.IS_VALID)
            }
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                $this.logUtil.putF_3(('End: ' + [JR]::str($isValid)), $this, $this.commonStrings.IS_VALID)
            }
            return $isValid
        } catch {
            $jcaughtN69838 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69838, [Exception])) {
                $e = $jcaughtN69838
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4('Failed to validate form', $this, $this.commonStrings.IS_VALID, $e)
            }
            return $false
            } else {
                throw $jcaughtN69838
            }
        }
        return $null
    }
    [object] validationInfo_0() {
        try {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            return $stringBuffer.toString_0()
        } catch {
            $jcaughtN70367 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70367, [Exception])) {
                $e = $jcaughtN70367
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to generate validation error info', $this, 'validationInfo()', $e)
            }
            return 'Error Validating Form'
            } else {
                throw $jcaughtN70367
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
        $node = [ModDomHelper]::createNameValueNodes_3($document, [BodyData]::getInstance_0().NAME, [StringUtil]::getInstance_0().EMPTY_STRING)
        return $node
        return $null
    }
}


