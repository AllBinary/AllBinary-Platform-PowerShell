# Generated Code Do Not Modify
# package views.admin.storefront

class UpdateValidationStoreFrontView : StoreFrontComponent {
    static [string] $jinterfaces = ' ValidationComponentInterface '
    [object] $logUtil = $null

    [void] initFields_UpdateValidationStoreFrontView() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_UpdateValidationStoreFrontView_1($transformInfoInterface_l) {
        $this.jinit_StoreFrontComponent_1($transformInfoInterface_l)
        $this.initFields_UpdateValidationStoreFrontView()
        return $this
    }
    [object] isValid_0() {
        try {
            $valid = $true
            if (([JR]::eq($this.newStoreFrontInterface.isValid_0(), $false))) {
                $valid = $false
            }
            if (([JR]::isNull([StoreFrontFactory]::getInstance_1($this.newStoreFrontInterface.getName_0())))) {
                $valid = $false
            }
            return $valid
        } catch {
            $jcaughtN71240 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71240, [Exception])) {
                $e = $jcaughtN71240
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to validate form', $this, $this.commonStrings.IS_VALID, $e)
            }
            return $false
            } else {
                throw $jcaughtN71240
            }
        }
        return $null
    }
    [object] validationInfo_0() {
        try {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            if (([JR]::eq($this.newStoreFrontInterface.isValid_0(), $false))) {
                $stringBuffer.append_1($this.newStoreFrontInterface.validationInfo_0())
            }
            if (([JR]::isNull([StoreFrontFactory]::getInstance_1($this.newStoreFrontInterface.getName_0())))) {
                $stringBuffer.append_1('Store does not exist<br>')
            }
            return $stringBuffer.toString_0()
        } catch {
            $jcaughtN71680 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71680, [Exception])) {
                $e = $jcaughtN71680
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to generate validation error info', $this, 'validationInfo()', $e)
            }
            return 'Error Validating Form'
            } else {
                throw $jcaughtN71680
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
    [object] getTransformInfoInterface_0() {
        return ([StoreFrontComponent]$this).getTransformInfoInterface_0()
        return $null
    }
}


