# Generated Code Do Not Modify
# package admin.taghelpers

class PaymentGatewayHelperFactory : TagHelperFactory {
    [object] $logUtil = $null

    [void] initFields_PaymentGatewayHelperFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_PaymentGatewayHelperFactory_0() {
        $this.jinit_TagHelperFactory_0()
        $this.initFields_PaymentGatewayHelperFactory()
        return $this
    }
    [object] getInstance_2($hashMap, $pageContext) {
        try {
            return [PaymentGatewayHelper]::new().jinit_PaymentGatewayHelper_2($hashMap, $pageContext)
        } catch {
            $jcaughtN68890 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68890, [Exception])) {
                $e = $jcaughtN68890
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORYERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.GET_INSTANCE, $e)
            }
            return $null
            } else {
                throw $jcaughtN68890
            }
        }
        return $null
    }
}


