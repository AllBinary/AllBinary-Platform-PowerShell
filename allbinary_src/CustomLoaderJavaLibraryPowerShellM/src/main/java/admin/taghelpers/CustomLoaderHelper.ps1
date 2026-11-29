# Generated Code Do Not Modify
# package admin.taghelpers

class CustomLoaderHelper : JObject {
    [object] $logUtil = $null
    [object] $commonStrings = $null

    [void] initFields_CustomLoaderHelper() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_CustomLoaderHelper_2($hashMap, $pageContext) {
        $this.jinit_JObject_0()
        $this.initFields_CustomLoaderHelper()
        return $this
    }
    [object] jinit_CustomLoaderHelper_0() {
        $this.jinit_JObject_0()
        $this.initFields_CustomLoaderHelper()
        return $this
    }
    [object] getWebappPath_0() {
        try {
            return [URLGLOBALS]::getWebappPath_0()
        } catch {
            $jcaughtN68489 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68489, [Exception])) {
                $e = $jcaughtN68489
            return $null
            } else {
                throw $jcaughtN68489
            }
        }
        return $null
    }
    [void] setWebappPath_1($path) {
        try {
            $urlGlobals = [AppUrlGlobals]::new().jinit_AppUrlGlobals_0()
            $urlGlobals.setWebappPath_1($path)
            [URLGLOBALS]::init_1($urlGlobals)
        } catch {
            $jcaughtN68603 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68603, [Exception])) {
                $e = $jcaughtN68603
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'setWebappPath()', $e)
            }
            } else {
                throw $jcaughtN68603
            }
        }
    }
}


