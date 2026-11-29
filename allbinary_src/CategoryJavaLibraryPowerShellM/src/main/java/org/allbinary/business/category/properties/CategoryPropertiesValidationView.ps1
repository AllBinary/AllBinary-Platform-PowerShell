# Generated Code Do Not Modify
# package org.allbinary.business.category.properties

class CategoryPropertiesValidationView : CategoryPropertiesView {
    static [string] $jinterfaces = ' ValidationInterface '
    [object] $logUtil = $null

    [void] initFields_CategoryPropertiesValidationView() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_CategoryPropertiesValidationView_1($categoryPropertiesInterface_l) {
        $this.jinit_CategoryPropertiesView_1($categoryPropertiesInterface_l)
        $this.initFields_CategoryPropertiesValidationView()
        return $this
    }
    [object] isValid_0() {
        return $this.categoryPropertiesInterface.isValid_0()
        return $null
    }
    [object] validationInfo_0() {
        try {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1($this.categoryPropertiesInterface.validationInfo_0())
            return $stringBuffer.toString_0()
        } catch {
            $jcaughtN69086 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69086, [Exception])) {
                $e = $jcaughtN69086
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to generate validation info error', $this, 'validationInfo()', $e)
            }
            return 'Error Validating Data'
            } else {
                throw $jcaughtN69086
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


