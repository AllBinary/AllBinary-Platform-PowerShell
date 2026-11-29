# Generated Code Do Not Modify
# package taghelpers

class OrderHistoryHelperFactory : JObject {
    [object] $logUtil = $null

    [void] initFields_OrderHistoryHelperFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_OrderHistoryHelperFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_OrderHistoryHelperFactory()
        return $this
    }
    [object] getInstance_2($hashMap, $pageContext) {
        try {
            return [OrderHistoryHelper]::new().jinit_OrderHistoryHelper_2($hashMap, $pageContext)
        } catch {
            $jcaughtN69543 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69543, [Exception])) {
                $e = $jcaughtN69543
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORYERROR)) {
                $commonStrings = [CommonStrings]::getInstance_0()
                $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.GET_INSTANCE, $e)
            }
            return $null
            } else {
                throw $jcaughtN69543
            }
        }
        return $null
    }
}


