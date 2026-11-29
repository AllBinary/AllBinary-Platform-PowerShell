# Generated Code Do Not Modify
# package admin.taghelpers

class BasicTextEmailHelperFactory : TagHelperFactory {
    [object] $logUtil = $null

    [void] initFields_BasicTextEmailHelperFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_BasicTextEmailHelperFactory_0() {
        $this.jinit_TagHelperFactory_0()
        $this.initFields_BasicTextEmailHelperFactory()
        return $this
    }
    [object] getInstance_2($hashMap, $pageContext) {
        try {
            return [BasicTextEmailHelper]::new().jinit_BasicTextEmailHelper_2($hashMap, $pageContext)
        } catch {
            $jcaughtN68453 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68453, [Exception])) {
                $e = $jcaughtN68453
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORYERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.GET_INSTANCE, $e)
            }
            return $null
            } else {
                throw $jcaughtN68453
            }
        }
        return $null
    }
}


