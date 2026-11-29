# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.template.customizer.widgets.title

class TitleValidation : TitleView {
    static [string] $jinterfaces = ' ValidationInterface '
    [object] $logUtil = $null

    [void] initFields_TitleValidation() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_TitleValidation_0() {
        $this.jinit_TitleView_0()
        $this.initFields_TitleValidation()
        return $this
    }
    [object] jinit_TitleValidation_1([object]$node) {
        $this.jinit_TitleView_1($node)
        $this.initFields_TitleValidation()
        return $this
    }
    [object] jinit_TitleValidation_1([object]$hashMap) {
        $this.jinit_TitleView_1($hashMap)
        $this.initFields_TitleValidation()
        return $this
    }
    [object] isValid_0() {
        try {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                $this.logUtil.putF_3('TitleValidation', $this, $this.commonStrings.IS_VALID)
            }
            $valid = $true
            if ((-not [StringValidationUtil]::getInstance_0().isValidRequired_3($this.getTitle_0(), 1, [TitleData]::getInstance_0().MAXLEN))) {
                $valid = $false
            }
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                $this.logUtil.putF_3(('TitleValidation: ' + [JR]::str($valid)), $this, $this.commonStrings.IS_VALID)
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
            $jcaughtN70246 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70246, [Exception])) {
                $e = $jcaughtN70246
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to generate validation error info', $this, 'validationInfo()', $e)
            }
            return 'Error Validating Form'
            } else {
                throw $jcaughtN70246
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


