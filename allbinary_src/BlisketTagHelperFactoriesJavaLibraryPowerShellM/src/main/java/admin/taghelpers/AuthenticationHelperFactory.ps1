# Generated Code Do Not Modify
# package admin.taghelpers

class AuthenticationHelperFactory : TagHelperFactory {
    [object] $logUtil = $null

    [void] initFields_AuthenticationHelperFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_AuthenticationHelperFactory_0() {
        $this.jinit_TagHelperFactory_0()
        $this.initFields_AuthenticationHelperFactory()
        return $this
    }
    [object] getInstance_2([object]$hashMap, [object]$pageContext) {
        try {
            return [AuthenticationHelper]::new().jinit_AuthenticationHelper_2($hashMap, $pageContext)
        } catch {
            $jcaughtN69127 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69127, [Exception])) {
                $e = $jcaughtN69127
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORYERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.GET_INSTANCE, $e)
            }
            return $null
            } else {
                throw $jcaughtN69127
            }
        }
        return $null
    }
    [object] getInstance_2([object]$hashMap, [object]$httpServletRequest) {
        try {
            return [AuthenticationHelper]::new().jinit_AuthenticationHelper_2($hashMap, $httpServletRequest)
        } catch {
            $jcaughtN69426 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69426, [Exception])) {
                $e = $jcaughtN69426
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORYERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.GET_INSTANCE, $e)
            }
            return $null
            } else {
                throw $jcaughtN69426
            }
        }
        return $null
    }
}


