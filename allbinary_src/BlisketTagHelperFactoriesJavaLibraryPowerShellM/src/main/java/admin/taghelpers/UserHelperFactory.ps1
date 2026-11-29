# Generated Code Do Not Modify
# package admin.taghelpers

class UserHelperFactory : TagHelperFactory {
    [object] $logUtil = $null

    [void] initFields_UserHelperFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_UserHelperFactory_0() {
        $this.jinit_TagHelperFactory_0()
        $this.initFields_UserHelperFactory()
        return $this
    }
    [object] getInstance_2($hashMap, $pageContext) {
        try {
            return [UserHelper]::new().jinit_UserHelper_2($hashMap, $pageContext)
        } catch {
            $jcaughtN85217 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN85217, [Exception])) {
                $e = $jcaughtN85217
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORYERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.GET_INSTANCE, $e)
            }
            return $null
            } else {
                throw $jcaughtN85217
            }
        }
        return $null
    }
}


