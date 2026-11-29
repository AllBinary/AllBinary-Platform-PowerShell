# Generated Code Do Not Modify
# package admin.taghelpers

class BasketRequestHelper : TagHelper {
    [object] $logUtil = $null
    [object] $basicItemData = $null
    [object] $weblisketSession = $null
    [object] $storeFrontInterface = $null
    [object] $propertiesHashMap = $null
    [object] $pageContext = $null
    [object] $request = $null
    [object] $id = $null
    [object] $num = $null
    [object] $MAX = 0

    [void] initFields_BasketRequestHelper() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.basicItemData = [BasicItemData]::getInstance_0()
        $this.MAX = 200
    }
    [object] jinit_BasketRequestHelper_2($propertiesHashMap_l, $pageContext_l) {
        $this.jinit_TagHelper_0()
        $this.initFields_BasketRequestHelper()
        $this.propertiesHashMap = $propertiesHashMap_l
        $this.pageContext = $pageContext_l
        $this.request = $pageContext_l.getRequest_0()
        $storeName = $propertiesHashMap_l.get_1([StoreFrontData]::getInstance_0().NAME)
        if ((-not [JR]::isNull($storeName))) {
            $this.storeFrontInterface = [StoreFrontFactory]::getInstance_1($storeName)
        } else {
            $this.storeFrontInterface = [StoreFront]::new().jinit_StoreFront_0()
        }
        $this.weblisketSession = [WeblisketSession]::new().jinit_WeblisketSession_2($propertiesHashMap_l, $pageContext_l)
        $this.getFormData_0()
        return $this
    }
    [void] getFormData_0() {
        $this.id = $this.request.getParameter_1($this.basicItemData.ID)
        $this.num = $this.request.getParameter_1([BasketData]::ITEMTOTALINBASKET)
    }
    [object] addItemToBasket_0() {
        try {
            if (((-not [JR]::isNull($this.id)) -and (-not [JR]::isNull($this.num)))) {
                $basket = $this.weblisketSession.getOrder_0().getBasket_0()
                if (([JR]::isNull([InventoryEntityFactory]::getInstance_0().getInventoryEntityInstance_0().getItem_1($this.id)))) {
                    return $false
                }
                $basket.addItem_2($this.id, $this.num)
            }
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3('Successfully added item to Basket', $this, 'addItemToBasket()')
            }
            return $true
        } catch {
            $jcaughtN73008 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN73008, [Exception])) {
                $e = $jcaughtN73008
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'addItemToBasket()', $e)
            }
            return $false
            } else {
                throw $jcaughtN73008
            }
        }
        return $null
    }
    [object] removeItemFromBasket_0() {
        try {
            if ((-not [JR]::isNull($this.id))) {
                $basket = $this.weblisketSession.getOrder_0().getBasket_0()
                $basket.removeItem_1($this.id)
            }
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3('Successfully removed item from Basket', $this, 'removeItemFromBasket()')
            }
            return $true
        } catch {
            $jcaughtN73576 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN73576, [Exception])) {
                $e = $jcaughtN73576
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'removeItemFromBasket()', $e)
            }
            return $false
            } else {
                throw $jcaughtN73576
            }
        }
        return $null
    }
    [object] adjustBasket_0() {
        try {
            $basket = $this.weblisketSession.getOrder_0().getBasket_0()
            if (((-not [JR]::isNull($this.id)) -and (-not [JR]::isNull($this.num)))) {
                $basket.adjustItem_2($this.id, $this.num)
            }
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3('Successfull Adjusted Basket', $this, 'adjustBasket()')
            }
            return $true
        } catch {
            $jcaughtN74027 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN74027, [Exception])) {
                $e = $jcaughtN74027
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'adjustBasket()', $e)
            }
            return $false
            } else {
                throw $jcaughtN74027
            }
        }
        return $null
    }
}


