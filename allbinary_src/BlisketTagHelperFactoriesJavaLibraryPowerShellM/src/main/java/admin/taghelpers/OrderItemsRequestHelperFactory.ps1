# Generated Code Do Not Modify
# package admin.taghelpers

class OrderItemsRequestHelperFactory : TagHelperFactory {
    [object] $logUtil = $null

    [void] initFields_OrderItemsRequestHelperFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_OrderItemsRequestHelperFactory_0() {
        $this.jinit_TagHelperFactory_0()
        $this.initFields_OrderItemsRequestHelperFactory()
        return $this
    }
    [object] getInstance_2($hashMap, $pageContext) {
        try {
            return [OrderItemsRequestHelper]::new().jinit_OrderItemsRequestHelper_2($hashMap, $pageContext)
        } catch {
            $jcaughtN68475 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68475, [Exception])) {
                $e = $jcaughtN68475
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORYERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.GET_INSTANCE, $e)
            }
            return $null
            } else {
                throw $jcaughtN68475
            }
        }
        return $null
    }
}


