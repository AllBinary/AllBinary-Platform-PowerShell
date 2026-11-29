# Generated Code Do Not Modify
# package admin.taghelpers

class BasketHelperFactory : TagHelperFactory {
    [object] $logUtil = $null

    [void] initFields_BasketHelperFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_BasketHelperFactory_0() {
        $this.jinit_TagHelperFactory_0()
        $this.initFields_BasketHelperFactory()
        return $this
    }
    [object] getInstance_2($hashMap, $pageContext) {
        try {
            return [BasketHelper]::new().jinit_BasketHelper_2($hashMap, $pageContext)
        } catch {
            $jcaughtN69240 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69240, [Exception])) {
                $e = $jcaughtN69240
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORYERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.GET_INSTANCE, $e)
            }
            return $null
            } else {
                throw $jcaughtN69240
            }
        }
        return $null
    }
}


