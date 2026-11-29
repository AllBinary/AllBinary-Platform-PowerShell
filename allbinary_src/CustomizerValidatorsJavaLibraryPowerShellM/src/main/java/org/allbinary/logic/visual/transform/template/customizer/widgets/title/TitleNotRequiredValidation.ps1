# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.template.customizer.widgets.title

class TitleNotRequiredValidation : TitleView {
    static [string] $jinterfaces = ' ValidationInterface '
    [object] $logUtil = $null

    [void] initFields_TitleNotRequiredValidation() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_TitleNotRequiredValidation_0() {
        $this.jinit_TitleView_0()
        $this.initFields_TitleNotRequiredValidation()
        return $this
    }
    [object] jinit_TitleNotRequiredValidation_1([object]$node) {
        $this.jinit_TitleView_1($node)
        $this.initFields_TitleNotRequiredValidation()
        return $this
    }
    [object] jinit_TitleNotRequiredValidation_1([object]$hashMap) {
        $this.jinit_TitleView_1($hashMap)
        $this.initFields_TitleNotRequiredValidation()
        return $this
    }
    [object] isValid_0() {
        try {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.IS_VALID)
            }
            $valid = $true
            if ((-not [StringValidationUtil]::getInstance_0().isValidNotRequired_3($this.getTitle_0(), 0, [TitleData]::getInstance_0().MAXLEN))) {
                $valid = $false
            }
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
                $stringBuffer.append_1('Title: ')
                $stringBuffer.append_1($this.getTitle_0())
                $stringBuffer.append_1('End: ')
                $stringBuffer.appendboolean_1($valid)
                $this.logUtil.putF_3($stringBuffer.toString_0(), $this, $this.commonStrings.IS_VALID)
            }
            return $valid
        } catch {
            $jcaughtN69621 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69621, [Exception])) {
                $e = $jcaughtN69621
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to validate form', $this, $this.commonStrings.IS_VALID, $e)
            }
            return $false
            } else {
                throw $jcaughtN69621
            }
        }
        return $null
    }
    [object] validationInfo_0() {
        try {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1('Title is not valid.')
            return $stringBuffer.toString_0()
        } catch {
            $jcaughtN70418 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70418, [Exception])) {
                $e = $jcaughtN70418
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to generate validation error info', $this, 'validationInfo()', $e)
            }
            return 'Error Validating Form'
            } else {
                throw $jcaughtN70418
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


