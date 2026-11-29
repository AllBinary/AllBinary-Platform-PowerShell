# Generated Code Do Not Modify
# package admin.taghelpers

class OrderHistoryHelperFactory : TagHelperFactory {
    [object] $logUtil = $null

    [void] initFields_OrderHistoryHelperFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_OrderHistoryHelperFactory_0() {
        $this.jinit_TagHelperFactory_0()
        $this.initFields_OrderHistoryHelperFactory()
        return $this
    }
    [object] getInstance_2($hashMap, $pageContext) {
        try {
            return [OrderHistoryHelper]::new().jinit_OrderHistoryHelper_2($hashMap, $pageContext)
        } catch {
            $jcaughtN69483 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69483, [Exception])) {
                $e = $jcaughtN69483
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORYERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.GET_INSTANCE, $e)
            }
            return $null
            } else {
                throw $jcaughtN69483
            }
        }
        return $null
    }
}


