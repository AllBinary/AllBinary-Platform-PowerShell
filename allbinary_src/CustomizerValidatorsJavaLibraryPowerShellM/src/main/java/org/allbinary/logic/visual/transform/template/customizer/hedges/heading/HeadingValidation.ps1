# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.template.customizer.hedges.heading

class HeadingValidation : Validation {
    static [string] $jinterfaces = ' DomNodeInterface '
    [object] $logUtil = $null
    [object] $title = $null
    [object] $logo = $null

    [void] initFields_HeadingValidation() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_HeadingValidation_0() {
        $this.jinit_Validation_0()
        $this.initFields_HeadingValidation()
        $this.title = [TitleValidation]::new().jinit_TitleValidation_0()
        $this.logo = [LogoValidation]::new().jinit_LogoValidation_0()
        return $this
    }
    [object] jinit_HeadingValidation_1([object]$document) {
        $this.jinit_Validation_0()
        $this.initFields_HeadingValidation()
        $headingNodeList = $document.getElementsByTagName_1([HeadingData]::NAME)
        $titleNode = [DomSearchHelper]::getNode_2([TitleData]::getInstance_0().NAME, $headingNodeList.item_1(0).getChildNodes_0())
        $logoNode = [DomSearchHelper]::getNode_2([LogoData]::getInstance_0().NAME, $headingNodeList.item_1(0).getChildNodes_0())
        $this.title = [TitleValidation]::new().jinit_TitleValidation_1($titleNode)
        $this.logo = [LogoValidation]::new().jinit_LogoValidation_1($logoNode)
        return $this
    }
    [object] jinit_HeadingValidation_1([object]$hashMap) {
        $this.jinit_Validation_0()
        $this.initFields_HeadingValidation()
        $this.getFormData_1($hashMap)
        return $this
    }
    [void] getFormData_1($hashMap) {
        $this.title = [TitleValidation]::new().jinit_TitleValidation_1($hashMap)
        $this.logo = [LogoValidation]::new().jinit_LogoValidation_1($hashMap)
    }
    [object] isValid_0() {
        try {
            $valid = $true
            $titleValid = $true
            $logoValid = $true
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.IS_VALID)
            }
            if ((-not $this.title.isValid_0().booleanValue_0())) {
                $titleValid = $false
            }
            if ((-not $this.logo.isValid_0().booleanValue_0())) {
                $logoValid = $false
            } else {
                $this.logo.processLogoFile_0()
            }
            if (((-not $titleValid.booleanValue_0()) -and (-not $logoValid.booleanValue_0()))) {
                $valid = $false
            }
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                $this.logUtil.putF_3(('HeadingValidation: ' + [JR]::str($valid)), $this, $this.commonStrings.IS_VALID)
            }
            return $valid
        } catch {
            $jcaughtN70673 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70673, [Exception])) {
                $e = $jcaughtN70673
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4('Failed to validate form', $this, $this.commonStrings.IS_VALID, $e)
            }
            return $false
            } else {
                throw $jcaughtN70673
            }
        }
        return $null
    }
    [object] validationInfo_0() {
        try {
            $valid = $true
            $titleValid = $true
            $logoValid = $true
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            if ((-not $this.title.isValid_0().booleanValue_0())) {
                $titleValid = $false
            }
            if ((-not $this.logo.isValid_0().booleanValue_0())) {
                $logoValid = $false
            }
            if (((-not $titleValid.booleanValue_0()) -and (-not $logoValid.booleanValue_0()))) {
                $valid = $false
            }
            if ((-not $valid.booleanValue_0())) {
                $stringBuffer.append_1('Include a title and/or logo for the header.')
            }
            return $stringBuffer.toString_0()
        } catch {
            $jcaughtN71557 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71557, [Exception])) {
                $e = $jcaughtN71557
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4('Failed to generate validation error info', $this, 'validationInfo()', $e)
            }
            return 'Error Validating Form'
            } else {
                throw $jcaughtN71557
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
        $node = $document.createElement_1([HeadingData]::NAME)
        $node.appendChild_1($this.logo.toXmlNode_1($document))
        $node.appendChild_1($this.title.toXmlNode_1($document))
        return $node
        return $null
    }
}


