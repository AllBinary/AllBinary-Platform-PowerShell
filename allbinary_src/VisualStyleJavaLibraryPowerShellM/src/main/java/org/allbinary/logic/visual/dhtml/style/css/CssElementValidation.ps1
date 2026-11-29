# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.style.css

class CssElementValidation : CssElementView {
    static [string] $jinterfaces = ' ValidationInterface '
    [object] $logUtil = $null

    [void] initFields_CssElementValidation() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_CssElementValidation_0() {
        $this.jinit_CssElementView_0()
        $this.initFields_CssElementValidation()
        return $this
    }
    [object] jinit_CssElementValidation_1($node) {
        $this.jinit_CssElementView_1($node)
        $this.initFields_CssElementValidation()
        return $this
    }
    [object] isValid_0() {
        try {
            $valid = $true
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                $this.logUtil.putF_3('CssElementValidation', $this, $this.commonStrings.IS_VALID)
            }
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                $this.logUtil.putF_3(('CssElementValidation: ' + [JR]::str($valid)), $this, $this.commonStrings.IS_VALID)
            }
            return $valid
        } catch {
            $jcaughtN69203 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69203, [Exception])) {
                $e = $jcaughtN69203
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to validate data', $this, $this.commonStrings.IS_VALID, $e)
            }
            return $false
            } else {
                throw $jcaughtN69203
            }
        }
        return $null
    }
    [object] validationInfo_0() {
        try {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1($this.getValue_0())
            $stringBuffer.append_1(' Css Style is not valid.')
            return $stringBuffer.toString_0()
        } catch {
            $jcaughtN69721 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69721, [Exception])) {
                $e = $jcaughtN69721
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to generate validation info error', $this, 'validationInfo()', $e)
            }
            return 'Error Validating Data'
            } else {
                throw $jcaughtN69721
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


