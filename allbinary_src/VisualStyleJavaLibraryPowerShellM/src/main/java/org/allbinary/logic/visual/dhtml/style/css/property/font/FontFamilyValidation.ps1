# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.style.css.property.font

class FontFamilyValidation : FontFamilyView {
    static [string] $jinterfaces = ' ValidationInterface '
    [object] $logUtil = $null

    [void] initFields_FontFamilyValidation() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_FontFamilyValidation_0() {
        $this.jinit_FontFamilyView_0()
        $this.initFields_FontFamilyValidation()
        return $this
    }
    [object] jinit_FontFamilyValidation_1($node) {
        $this.jinit_FontFamilyView_1($node)
        $this.initFields_FontFamilyValidation()
        return $this
    }
    [object] isValid_0() {
        try {
            $valid = $true
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                $this.logUtil.putF_3('FontFamilyValidation', $this, $this.commonStrings.IS_VALID)
            }
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                $this.logUtil.putF_3(('CssValidation: ' + [JR]::str($valid)), $this, $this.commonStrings.IS_VALID)
            }
            return $valid
        } catch {
            $jcaughtN69236 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69236, [Exception])) {
                $e = $jcaughtN69236
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to validate data', $this, $this.commonStrings.IS_VALID, $e)
            }
            return $false
            } else {
                throw $jcaughtN69236
            }
        }
        return $null
    }
    [object] validationInfo_0() {
        try {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1('Css Font Family Property Validation Error')
            return $stringBuffer.toString_0()
        } catch {
            $jcaughtN69765 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69765, [Exception])) {
                $e = $jcaughtN69765
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to generate validation info error', $this, 'validationInfo()', $e)
            }
            return 'Error Validating Data'
            } else {
                throw $jcaughtN69765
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
}


