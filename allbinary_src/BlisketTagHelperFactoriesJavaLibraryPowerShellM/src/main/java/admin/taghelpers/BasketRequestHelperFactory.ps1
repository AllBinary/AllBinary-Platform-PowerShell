# Generated Code Do Not Modify
# package admin.taghelpers

class BasketRequestHelperFactory : TagHelperFactory {
    [object] $logUtil = $null

    [void] initFields_BasketRequestHelperFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_BasketRequestHelperFactory_0() {
        $this.jinit_TagHelperFactory_0()
        $this.initFields_BasketRequestHelperFactory()
        return $this
    }
    [object] getInstance_2($hashMap, $pageContext) {
        try {
            return [BasketRequestHelper]::new().jinit_BasketRequestHelper_2($hashMap, $pageContext)
        } catch {
            $jcaughtN69442 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69442, [Exception])) {
                $e = $jcaughtN69442
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORYERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.GET_INSTANCE, $e)
            }
            return $null
            } else {
                throw $jcaughtN69442
            }
        }
        return $null
    }
}


