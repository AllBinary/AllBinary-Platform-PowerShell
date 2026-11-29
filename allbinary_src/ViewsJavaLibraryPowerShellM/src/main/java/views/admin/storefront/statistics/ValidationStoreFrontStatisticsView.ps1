# Generated Code Do Not Modify
# package views.admin.storefront.statistics

class ValidationStoreFrontStatisticsView : StoreFrontStatisticsComponent {
    static [string] $jinterfaces = ' ValidationComponentInterface '
    [object] $logUtil = $null
    [object] $newStoreFrontInterface = $null

    [void] initFields_ValidationStoreFrontStatisticsView() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_ValidationStoreFrontStatisticsView_1($transformInfoInterface_l) {
        $this.jinit_StoreFrontStatisticsComponent_1($transformInfoInterface_l)
        $this.initFields_ValidationStoreFrontStatisticsView()
        return $this
    }
    [object] isValid_0() {
        try {
            $valid = $true
            return $valid
        } catch {
            $jcaughtN70626 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70626, [Exception])) {
                $e = $jcaughtN70626
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to validate form', $this, $this.commonStrings.IS_VALID, $e)
            }
            return $false
            } else {
                throw $jcaughtN70626
            }
        }
        return $null
    }
    [object] validationInfo_0() {
        try {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1('Never')
            return $stringBuffer.toString_0()
        } catch {
            $jcaughtN70895 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70895, [Exception])) {
                $e = $jcaughtN70895
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to generate validation error info', $this, 'validationInfo()', $e)
            }
            return 'Error Validating Form'
            } else {
                throw $jcaughtN70895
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
        return ([StoreFrontStatisticsComponent]$this).getTransformInfoInterface_0()
        return $null
    }
}


