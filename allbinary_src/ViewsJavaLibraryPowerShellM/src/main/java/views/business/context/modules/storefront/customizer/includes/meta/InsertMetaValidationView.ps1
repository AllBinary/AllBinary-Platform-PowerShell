# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer.includes.meta

class InsertMetaValidationView : MetaView {
    static [string] $jinterfaces = ' ValidationComponentInterface '
    [object] $logUtil = $null

    [void] initFields_InsertMetaValidationView() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_InsertMetaValidationView_1($transformInfoInterface_l) {
        $this.jinit_MetaView_1($transformInfoInterface_l)
        $this.initFields_InsertMetaValidationView()
        return $this
    }
    [object] toXmlDoc_0() {
        return $null
        return $null
    }
    [object] isValid_0() {
        try {
            $isValid = $true
            [CustomizerUtil]::getInstance_0().insert_2($this.getTransformInfoInterface_0(), $this)
            return $isValid
        } catch {
            $jcaughtN70456 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70456, [Exception])) {
                $e = $jcaughtN70456
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to validate', $this, $this.commonStrings.IS_VALID, $e)
            }
            return $false
            } else {
                throw $jcaughtN70456
            }
        }
        return $null
    }
    [object] validationInfo_0() {
        try {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            return $stringBuffer.toString_0()
        } catch {
            $jcaughtN70786 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70786, [Exception])) {
                $e = $jcaughtN70786
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to generate validation error info', $this, 'validationInfo()', $e)
            }
            return 'Error Getting Validation Info'
            } else {
                throw $jcaughtN70786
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
        return ([MetaView]$this).getTransformInfoInterface_0()
        return $null
    }
}


