# Generated Code Do Not Modify
# package admin.taghelpers

class AuthenticationRequestHelperFactory : TagHelperFactory {
    [object] $logUtil = $null

    [void] initFields_AuthenticationRequestHelperFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_AuthenticationRequestHelperFactory_0() {
        $this.jinit_TagHelperFactory_0()
        $this.initFields_AuthenticationRequestHelperFactory()
        return $this
    }
    [object] getInstance_2([object]$hashMap, [object]$pageContext) {
        try {
            return [AuthenticationRequestHelper]::new().jinit_AuthenticationRequestHelper_2($hashMap, $pageContext)
        } catch {
            $jcaughtN68870 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68870, [Exception])) {
                $e = $jcaughtN68870
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORYERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.GET_INSTANCE, $e)
            }
            return $null
            } else {
                throw $jcaughtN68870
            }
        }
        return $null
    }
    [object] getInstance_2([object]$hashMap, [object]$httpServletRequest) {
        try {
            return [AuthenticationRequestHelper]::new().jinit_AuthenticationRequestHelper_2($hashMap, $httpServletRequest)
        } catch {
            $jcaughtN69169 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69169, [Exception])) {
                $e = $jcaughtN69169
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORYERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.GET_INSTANCE, $e)
            }
            return $null
            } else {
                throw $jcaughtN69169
            }
        }
        return $null
    }
}


