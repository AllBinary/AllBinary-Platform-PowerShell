# Generated Code Do Not Modify
# package admin.taghelpers

class BillingAddressHelperFactory : TagHelperFactory {
    [object] $logUtil = $null

    [void] initFields_BillingAddressHelperFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_BillingAddressHelperFactory_0() {
        $this.jinit_TagHelperFactory_0()
        $this.initFields_BillingAddressHelperFactory()
        return $this
    }
    [object] getInstance_2($hashMap, $pageContext) {
        try {
            return [BillingAddressHelper]::new().jinit_BillingAddressHelper_2($hashMap, $pageContext)
        } catch {
            $jcaughtN85840 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN85840, [Exception])) {
                $e = $jcaughtN85840
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORYERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.GET_INSTANCE, $e)
            }
            return $null
            } else {
                throw $jcaughtN85840
            }
        }
        return $null
    }
}


