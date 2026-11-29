# Generated Code Do Not Modify
# package views

class ValidationOnlyTempUtil : JObject {
    [object] $logUtil = $null
    static [object] $instance = $null

    static ValidationOnlyTempUtil() {
        [ValidationOnlyTempUtil]::instance = [ValidationOnlyTempUtil]::new().jinit_ValidationOnlyTempUtil_0()
    }

    [void] initFields_ValidationOnlyTempUtil() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [ValidationOnlyTempUtil]::instance
        return $null
    }
    [object] jinit_ValidationOnlyTempUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_ValidationOnlyTempUtil()
        return $this
    }
    [object] view_1($validationComponentInterface) {
        $commonStrings = [CommonStrings]::getInstance_0()
        try {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                $this.logUtil.putF_3(('View Name: ' + $validationComponentInterface.getTransformInfoInterface_0().getName_0()), $this, 'view()')
            }
            return [StringUtil]::getInstance_0().EMPTY_STRING
        } catch {
            $jcaughtN69001 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69001, [Exception])) {
                $e = $jcaughtN69001
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4($commonStrings.EXCEPTION, $this, 'view()', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN69001
            }
        }
        return $null
    }
}


