# Generated Code Do Not Modify
# package admin.taghelpers

class PaymentProcessHelperFactory : TagHelperFactory {
    [object] $logUtil = $null

    [void] initFields_PaymentProcessHelperFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_PaymentProcessHelperFactory_0() {
        $this.jinit_TagHelperFactory_0()
        $this.initFields_PaymentProcessHelperFactory()
        return $this
    }
    [object] getInstance_2($hashMap, $pageContext) {
        try {
            return [PaymentProcessHelper]::new().jinit_PaymentProcessHelper_2($hashMap, $pageContext)
        } catch {
            $jcaughtN68692 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68692, [Exception])) {
                $e = $jcaughtN68692
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORYERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.GET_INSTANCE, $e)
            }
            return $null
            } else {
                throw $jcaughtN68692
            }
        }
        return $null
    }
}


