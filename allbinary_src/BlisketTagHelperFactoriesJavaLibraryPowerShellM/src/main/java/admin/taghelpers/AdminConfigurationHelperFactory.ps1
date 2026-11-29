# Generated Code Do Not Modify
# package admin.taghelpers

class AdminConfigurationHelperFactory : TagHelperFactory {
    [object] $logUtil = $null

    [void] initFields_AdminConfigurationHelperFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_AdminConfigurationHelperFactory_0() {
        $this.jinit_TagHelperFactory_0()
        $this.initFields_AdminConfigurationHelperFactory()
        return $this
    }
    [object] getInstance_2($hashMap, $pageContext) {
        try {
            return [AdminConfigurationHelper]::new().jinit_AdminConfigurationHelper_2($hashMap, $pageContext)
        } catch {
            $jcaughtN68509 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68509, [Exception])) {
                $e = $jcaughtN68509
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORYERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.GET_INSTANCE, $e)
            }
            return $null
            } else {
                throw $jcaughtN68509
            }
        }
        return $null
    }
}


