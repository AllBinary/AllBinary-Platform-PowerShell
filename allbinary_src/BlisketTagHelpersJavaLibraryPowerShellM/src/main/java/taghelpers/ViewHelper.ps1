# Generated Code Do Not Modify
# package taghelpers

class ViewHelper : JObject {
    static [string] $jinterfaces = ' TransformInterface '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $abeClientInformation = $null
    [object] $componentInterface = $null
    [object] $NO_TYPE = 0

    [void] initFields_ViewHelper() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.abeClientInformation = [ServiceClientInformationInterfaceFactory]::getInstance_0()
        $this.NO_TYPE = 0
    }
    [object] jinit_ViewHelper_2($hashMap, $pageContext) {
        $this.jinit_JObject_0()
        $this.initFields_ViewHelper()
        $this.componentInterface = [TransformFactory]::getInstance_0().getInstance_3($this.abeClientInformation, $hashMap, $pageContext)
        return $this
    }
    [object] getTypeId_0() {
        return $this.NO_TYPE
        return $null
    }
    [object] view_0() {
        try {
            return $this.componentInterface.view_0()
        } catch {
            $jcaughtN70732 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70732, [Exception])) {
                $e = $jcaughtN70732
            $error_ = 'Failed to View: '
            if ((-not [JR]::isNull($this.componentInterface))) {
                $error_ = ([JR]::str($error_) + [JR]::getClass($this.componentInterface).getName_0())
            } else {
                $error_ = ([JR]::str($error_) + 'Unknown')
            }
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'view()', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN70732
            }
        }
        return $null
    }
    [object] toXmlDoc_0() {
        try {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1(('Hmm: ' + [JR]::str($this.componentInterface.getTransformDocumentInterface_0().getDoc_0()))))
        } catch {
            $jcaughtN71091 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71091, [Exception])) {
                $e = $jcaughtN71091
            $error_ = 'Failed to View: '
            if ((-not [JR]::isNull($this.componentInterface))) {
                $error_ = ([JR]::str($error_) + [JR]::getClass($this.componentInterface).getName_0())
            } else {
                $error_ = ([JR]::str($error_) + 'Unknown')
            }
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'view()', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN71091
            }
        }
        return $null
    }
    [object] getViewObject_0() {
        return $this.componentInterface
        return $null
    }
    [object] getTransformInfoInterface_0() {
        return $this.componentInterface.getTransformInfoInterface_0()
        return $null
    }
    [object] getTransformDocumentInterface_0() {
        return $null
        return $null
    }
    [void] setTransformDocumentInterface_1($viewDocumentInterface) {
        return
    }
}


