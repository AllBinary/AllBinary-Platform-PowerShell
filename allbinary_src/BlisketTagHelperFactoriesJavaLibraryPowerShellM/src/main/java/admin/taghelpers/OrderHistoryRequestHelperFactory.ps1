# Generated Code Do Not Modify
# package admin.taghelpers

class OrderHistoryRequestHelperFactory : TagHelperFactory {
    [object] $logUtil = $null

    [void] initFields_OrderHistoryRequestHelperFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_OrderHistoryRequestHelperFactory_0() {
        $this.jinit_TagHelperFactory_0()
        $this.initFields_OrderHistoryRequestHelperFactory()
        return $this
    }
    [object] getInstance_2($hashMap, $pageContext) {
        try {
            return [OrderHistoryRequestHelper]::new().jinit_OrderHistoryRequestHelper_2($hashMap, $pageContext)
        } catch {
            $jcaughtN68480 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68480, [Exception])) {
                $e = $jcaughtN68480
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORYERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.GET_INSTANCE, $e)
            }
            return $null
            } else {
                throw $jcaughtN68480
            }
        }
        return $null
    }
}


