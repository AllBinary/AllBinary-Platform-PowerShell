# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.template.customizer.page

class PageValidation : Validation {
    static [string] $jinterfaces = ' DomNodeInterface '
    [object] $logUtil = $null
    [object] $title = $null

    [void] initFields_PageValidation() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_PageValidation_0() {
        $this.jinit_Validation_0()
        $this.initFields_PageValidation()
        $this.title = [TitleValidation]::new().jinit_TitleValidation_0()
        return $this
    }
    [object] jinit_PageValidation_1([object]$document) {
        $this.jinit_Validation_0()
        $this.initFields_PageValidation()
        $node = [DomSearchHelper]::getNode_2([TitleData]::getInstance_0().NAME, $document.getElementsByTagName_1([PageData]::getInstance_0().NAME))
        $this.title = [TitleValidation]::new().jinit_TitleValidation_1($node)
        return $this
    }
    [object] jinit_PageValidation_1([object]$hashMap) {
        $this.jinit_Validation_0()
        $this.initFields_PageValidation()
        $this.getFormData_1($hashMap)
        return $this
    }
    [void] getFormData_1($hashMap) {
        $this.title = [TitleValidation]::new().jinit_TitleValidation_1($hashMap)
    }
    [object] isValid_0() {
        try {
            $valid = $true
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                $this.logUtil.putF_3('PageValidation', $this, $this.commonStrings.IS_VALID)
            }
            if ((-not $this.title.isValid_0().booleanValue_0())) {
                $valid = $false
            }
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                $this.logUtil.putF_3(('PageValidation: ' + [JR]::str($valid)), $this, $this.commonStrings.IS_VALID)
            }
            return $valid
        } catch {
            $jcaughtN69989 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69989, [Exception])) {
                $e = $jcaughtN69989
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4('Failed to validate form', $this, $this.commonStrings.IS_VALID, $e)
            }
            return $false
            } else {
                throw $jcaughtN69989
            }
        }
        return $null
    }
    [object] validationInfo_0() {
        try {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            if ((-not $this.title.isValid_0().booleanValue_0())) {
                $stringBuffer.append_1($this.title.validationInfo_0())
            }
            return $stringBuffer.toString_0()
        } catch {
            $jcaughtN70575 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70575, [Exception])) {
                $e = $jcaughtN70575
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4('Failed to generate validation error info', $this, 'validationInfo()', $e)
            }
            return 'Error Validating Form'
            } else {
                throw $jcaughtN70575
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
        $node = $document.createElement_1([PageData]::getInstance_0().NAME)
        $node.appendChild_1($this.title.toXmlNode_1($document))
        return $node
        return $null
    }
}


