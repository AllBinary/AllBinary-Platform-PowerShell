# Generated Code Do Not Modify
# package admin.taghelpers

class BasketHelper : TagHelper {
    [object] $logUtil = $null
    [object] $weblisketSession = $null
    [object] $storeFrontInterface = $null
    [object] $propertiesHashMap = $null
    [object] $pageContext = $null
    [object] $MAX = 0

    [void] initFields_BasketHelper() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.MAX = 200
    }
    [object] jinit_BasketHelper_2($hashMap, $pageContext_l) {
        $this.jinit_TagHelper_0()
        $this.initFields_BasketHelper()
        $this.propertiesHashMap = $hashMap
        $this.pageContext = $pageContext_l
        $storeName = $this.propertiesHashMap.get_1([StoreFrontData]::getInstance_0().NAME)
        if ((-not [JR]::isNull($storeName))) {
            $this.storeFrontInterface = [StoreFrontFactory]::getInstance_1($storeName)
        }
        $this.weblisketSession = [WeblisketSession]::new().jinit_WeblisketSession_2($hashMap, $pageContext_l)
        return $this
    }
    [object] isBasketEmpty_0() {
        try {
            $basket = $this.weblisketSession.getOrder_0().getBasket_0()
            if (($basket.getNumberOfItems_0().intValue_0() -le 0)) {
                return $true
            } else {
                return $false
            }
        } catch {
            $jcaughtN71090 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71090, [Exception])) {
                $e = $jcaughtN71090
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'isBasketEmpty()', $e)
            }
            return $true
            } else {
                throw $jcaughtN71090
            }
        }
        return $null
    }
}


