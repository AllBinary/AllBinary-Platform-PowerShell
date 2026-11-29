# Generated Code Do Not Modify
# package admin.taghelpers

class PaymentHelperFactory : TagHelperFactory {
    [object] $logUtil = $null

    [void] initFields_PaymentHelperFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_PaymentHelperFactory_0() {
        $this.jinit_TagHelperFactory_0()
        $this.initFields_PaymentHelperFactory()
        return $this
    }
    [object] getInstance_2($hashMap, $pageContext) {
        try {
            return [PaymentHelper]::new().jinit_PaymentHelper_2($hashMap, $pageContext)
        } catch {
            $jcaughtN85539 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN85539, [Exception])) {
                $e = $jcaughtN85539
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORYERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.GET_INSTANCE, $e)
            }
            return $null
            } else {
                throw $jcaughtN85539
            }
        }
        return $null
    }
}


