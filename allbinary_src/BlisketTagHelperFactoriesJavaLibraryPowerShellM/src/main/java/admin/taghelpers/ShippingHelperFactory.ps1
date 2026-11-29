# Generated Code Do Not Modify
# package admin.taghelpers

class ShippingHelperFactory : TagHelperFactory {
    [object] $logUtil = $null

    [void] initFields_ShippingHelperFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_ShippingHelperFactory_0() {
        $this.jinit_TagHelperFactory_0()
        $this.initFields_ShippingHelperFactory()
        return $this
    }
    [object] getInstance_2($hashMap, $pageContext) {
        try {
            return [ShippingHelper]::new().jinit_ShippingHelper_2($hashMap, $pageContext)
        } catch {
            $jcaughtN69206 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69206, [Exception])) {
                $e = $jcaughtN69206
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORYERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.GET_INSTANCE, $e)
            }
            return $null
            } else {
                throw $jcaughtN69206
            }
        }
        return $null
    }
}


