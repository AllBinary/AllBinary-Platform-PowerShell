# Generated Code Do Not Modify
# package admin.taghelpers

class AdminConfigurationRequestHelperFactory : TagHelperFactory {
    [object] $logUtil = $null

    [void] initFields_AdminConfigurationRequestHelperFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_AdminConfigurationRequestHelperFactory_0() {
        $this.jinit_TagHelperFactory_0()
        $this.initFields_AdminConfigurationRequestHelperFactory()
        return $this
    }
    [object] getInstance_2($hashMap, $pageContext) {
        try {
            return [AdminConfigurationRequestHelper]::new().jinit_AdminConfigurationRequestHelper_2($hashMap, $pageContext)
        } catch {
            $jcaughtN68525 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68525, [Exception])) {
                $e = $jcaughtN68525
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORYERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.GET_INSTANCE, $e)
            }
            return $null
            } else {
                throw $jcaughtN68525
            }
        }
        return $null
    }
}


