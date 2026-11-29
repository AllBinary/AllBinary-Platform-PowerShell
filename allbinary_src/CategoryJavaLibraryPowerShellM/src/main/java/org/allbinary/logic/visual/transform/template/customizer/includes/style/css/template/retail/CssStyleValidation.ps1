# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.template.customizer.includes.style.css.template.retail

class CssStyleValidation : Validation {
    static [string] $jinterfaces = ' DomNodeInterface '
    [object] $logUtil = $null
    [object] $cssStyleElementVector = $null

    [void] initFields_CssStyleValidation() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_CssStyleValidation_0() {
        $this.jinit_Validation_0()
        $this.initFields_CssStyleValidation()
        $this.cssStyleElementVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        return $this
    }
    [object] jinit_CssStyleValidation_1([object]$document) {
        $this.jinit_Validation_0()
        $this.initFields_CssStyleValidation()
        $this.cssStyleElementVector = [StylesValidationFactory]::getInstance_0().getInstance_1($document)
        return $this
    }
    [object] jinit_CssStyleValidation_1([object]$hashMap) {
        $this.jinit_Validation_0()
        $this.initFields_CssStyleValidation()
        $this.cssStyleElementVector = [StylesValidationFactory]::getInstance_1($hashMap)
        return $this
    }
    [object] isValid_0() {
        try {
            $isValid = $true
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.IS_VALID)
            }
            $size = $this.cssStyleElementVector.size_0()
            $i = 0
            for (; ($i -lt $size); $i++) {
                $styleValidationInterface = $this.cssStyleElementVector.get_1($i)
                if ((-not $styleValidationInterface.isValid_0().booleanValue_0())) {
                    $isValid = $false
                }
            }
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                $this.logUtil.putF_3(('End: ' + [JR]::str($isValid)), $this, $this.commonStrings.IS_VALID)
            }
            return $isValid
        } catch {
            $jcaughtN70677 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70677, [Exception])) {
                $e = $jcaughtN70677
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4('Failed to validate form', $this, $this.commonStrings.IS_VALID, $e)
            }
            return $false
            } else {
                throw $jcaughtN70677
            }
        }
        return $null
    }
    [object] validationInfo_0() {
        try {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            return $stringBuffer.toString_0()
        } catch {
            $jcaughtN71460 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71460, [Exception])) {
                $e = $jcaughtN71460
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to generate validation error info', $this, 'validationInfo()', $e)
            }
            return 'Error Validating Form'
            } else {
                throw $jcaughtN71460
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
        $node = $document.createElement_1([StylesData]::getInstance_0().NAME)
        $styleNode = $document.createElement_1([StyleData]::getInstance_0().NAME)
        $node.appendChild_1($styleNode)
        $size = $this.cssStyleElementVector.size_0()
        $i = 0
        for (; ($i -lt $size); $i++) {
            $styleDomNodeInterface = $this.cssStyleElementVector.get_1($i)
            $styleNode.appendChild_1($styleDomNodeInterface.toXmlNode_1($document))
        }
        return $node
        return $null
    }
}


