# Generated Code Do Not Modify
# package taghelpers

class OrderHistoryHelper : TagHelper {
    [object] $logUtil = $null
    [object] $weblisketSession = $null
    [object] $storeFrontInterface = $null
    [object] $propertiesHashMap = $null
    [object] $pageContext = $null
    [object] $request = $null
    [object] $streetAddress = $null
    [object] $id = $null
    [object] $groupId = $null
    [object] $status = $null
    [object] $newStatus = $null

    [void] initFields_OrderHistoryHelper() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_OrderHistoryHelper_2($propertiesHashMap_l, $pageContext_l) {
        $this.jinit_TagHelper_0()
        $this.initFields_OrderHistoryHelper()
        $this.propertiesHashMap = $propertiesHashMap_l
        $this.pageContext = $pageContext_l
        $this.request = $pageContext_l.getRequest_0()
        $storeName = $propertiesHashMap_l.get_1([StoreFrontData]::getInstance_0().NAME)
        $this.newStatus = $propertiesHashMap_l.get_1([OrderHistoryData]::STATUS)
        if ((-not [JR]::isNull($storeName))) {
            $this.storeFrontInterface = [StoreFrontFactory]::getInstance_1($storeName)
        }
        $this.getFormData_0()
        return $this
    }
    [void] getFormData_0() {
        $this.id = $this.request.getParameter_1([OrderData]::ID)
        $this.groupId = $this.request.getParameter_1([ShippingMethodData]::GROUP)
        if (([JR]::isNull($this.newStatus))) {
            $this.newStatus = $this.request.getParameter_1([OrderHistoryData]::STATUS)
        }
    }
    [object] setOrderStatus_0() {
        try {
            $success = ('Status successfully set to: ' + $this.status)
            $orderReviewInterface = [OrderHistoryFactory]::getInstance_1($this.id)
            $status_l = $orderReviewInterface.getStatus_0()
            if (($status_l.compareTo_1([OrderHistoryData]::CANCELLED) -eq 0)) {
                return (('Order ' + $this.id) + ' Already Cancelled<br/>')
            } elseif (($status_l.compareTo_1([OrderHistoryData]::SHIPPED) -eq 0)) {
                return (('Order ' + $this.id) + ' Already Shipped. You can''t cancel a shipped order.<br/>')
            } elseif (($status_l.compareTo_1([OrderHistoryData]::PREPROCESSING) -eq 0)) {
                return (('Order ' + $this.id) + ' has been cancelled.<br/>')
            } elseif (($status_l.compareTo_1([OrderHistoryData]::PARTIALLYSHIPPED) -eq 0)) {
                return (('Order ' + $this.id) + ' Partially Shipped. You can cancel unshipped items, but not the whole order.<br/>')
            } elseif (($status_l.compareTo_1([OrderHistoryData]::PROCESSING) -eq 0)) {
                $orderHistoryEntityInterface = [OrderHistoryEntityFactory]::getInstance_0()
                $orderHistoryEntityInterface.setStatus_2($this.id, $this.newStatus)
                return (('Order ' + $this.id) + ' has been cancelled.<br/>')
            }
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'setOrderStatus()')
            }
            return 'Error Setting Order Status'
        } catch {
            $jcaughtN74524 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN74524, [Exception])) {
                $e = $jcaughtN74524
            $error_ = 'Failed to set order status'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'setOrderStatus()', $e)
            }
            return (((($error_ + '<br/>') + 'Exception: ') + [JR]::str($e)) + '<br/>')
            } else {
                throw $jcaughtN74524
            }
        }
        return $null
    }
}


