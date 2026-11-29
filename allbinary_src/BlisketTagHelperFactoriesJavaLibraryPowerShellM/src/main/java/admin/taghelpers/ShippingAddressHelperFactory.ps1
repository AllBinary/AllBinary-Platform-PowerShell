# Generated Code Do Not Modify
# package admin.taghelpers

class ShippingAddressHelperFactory : TagHelperFactory {
    [object] $logUtil = $null

    [void] initFields_ShippingAddressHelperFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_ShippingAddressHelperFactory_0() {
        $this.jinit_TagHelperFactory_0()
        $this.initFields_ShippingAddressHelperFactory()
        return $this
    }
    [object] getInstance_2($hashMap, $pageContext) {
        try {
            return [ShippingAddressHelper]::new().jinit_ShippingAddressHelper_2($hashMap, $pageContext)
        } catch {
            $jcaughtN69208 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69208, [Exception])) {
                $e = $jcaughtN69208
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORYERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.GET_INSTANCE, $e)
            }
            return $null
            } else {
                throw $jcaughtN69208
            }
        }
        return $null
    }
}


