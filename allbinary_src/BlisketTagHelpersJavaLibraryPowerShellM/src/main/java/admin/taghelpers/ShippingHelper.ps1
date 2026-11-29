# Generated Code Do Not Modify
# package admin.taghelpers

class ShippingHelper : TagHelper {
    [object] $logUtil = $null
    [object] $weblisketSession = $null
    [object] $storeFrontInterface = $null
    [object] $propertiesHashMap = $null
    [object] $pageContext = $null
    [object] $request = $null
    [object] $shippingType = $null

    [void] initFields_ShippingHelper() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_ShippingHelper_2($hashMap, $pageContext_l) {
        $this.jinit_TagHelper_0()
        $this.initFields_ShippingHelper()
        $this.pageContext = $pageContext_l
        $this.request = $pageContext_l.getRequest_0()
        $storeName = $hashMap.get_1([StoreFrontData]::getInstance_0().NAME)
        if ((-not [JR]::isNull($storeName))) {
            $this.storeFrontInterface = [StoreFrontFactory]::getInstance_1($storeName)
        }
        $this.weblisketSession = [WeblisketSession]::new().jinit_WeblisketSession_2($hashMap, $pageContext_l)
        $this.getFormData_0()
        return $this
    }
    [void] getFormData_0() {
        $this.shippingType = $this.request.getParameter_1([ShippingMethodData]::NAME)
    }
    [object] setShippingType_0() {
        try {
            $success = 'Successfully Set Shipping Type'
            $order = $this.weblisketSession.getOrder_0()
            $order.setShippingMethod_1($this.shippingType)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'setShippingType()')
            }
            return $success
        } catch {
            $jcaughtN71251 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71251, [Exception])) {
                $e = $jcaughtN71251
            $error_ = 'Failed to view Shipping Type'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'setShippingType()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN71251
            }
        }
        return $null
    }
}


