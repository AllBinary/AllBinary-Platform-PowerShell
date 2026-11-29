# Generated Code Do Not Modify
# package admin.taghelpers

class OrderHistoryRequestHelper : TagHelper {
    [object] $logUtil = $null
    [object] $abeClientInformation = $null
    [object] $request = $null
    [object] $id = $null
    [object] $groupId = $null
    [object] $status = $null

    [void] initFields_OrderHistoryRequestHelper() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.abeClientInformation = [ServiceClientInformationInterfaceFactory]::getInstance_0()
    }
    [object] jinit_OrderHistoryRequestHelper_2($hashMap, $pageContext) {
        $this.jinit_TagHelper_0()
        $this.initFields_OrderHistoryRequestHelper()
        $this.request = $pageContext.getRequest_0()
        $this.getFormData_0()
        return $this
    }
    [void] getFormData_0() {
        $this.id = $this.request.getParameter_1([OrderData]::ID)
        $this.groupId = $this.request.getParameter_1([ShippingMethodData]::GROUP)
        $this.status = $this.request.getParameter_1([OrderHistoryData]::STATUS)
    }
    [object] setOrderStatus_0() {
        try {
            if (($this.groupId.compareTo_1([CommonPhoneStrings]::getInstance_0().ZERO) -ne 0)) {
                if ([OrderItemsEntityFactory]::getInstance_0().isEverythingShipped_1($this.id)) {
                    $this.status = [OrderHistoryData]::SHIPPED
                } else {
                    $this.status = [OrderHistoryData]::PARTIALLYSHIPPED
                }
            }
            $success = ('Status successfully set to: ' + $this.status)
            [OrderHistoryEntityFactory]::getInstance_0().setStatus_2($this.id, $this.status)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3('Success', $this, 'setOrderStatus()')
            }
            return $success
        } catch {
            $jcaughtN73746 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN73746, [Exception])) {
                $e = $jcaughtN73746
            $error_ = 'Failed to set order status'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'setOrderStatus()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN73746
            }
        }
        return $null
    }
    [object] setOrderStatus_1($newStatus) {
        try {
            if (([JR]::isNull($newStatus))) {
                $newStatus = $this.status
            }
            $success = ('Status successfully set to: ' + $newStatus)
            [OrderHistoryEntityFactory]::getInstance_0().setStatus_2($this.id, $newStatus)
            $orderHistory = [OrderHistoryEntityFactory]::getInstance_0().getOrder_1($this.id)
            [OrderStatusEmail]::new().jinit_OrderStatusEmail_2($this.abeClientInformation, $orderHistory).process_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3('Success', $this, 'setOrderStatus()')
            }
            return $success
        } catch {
            $jcaughtN74392 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN74392, [Exception])) {
                $e = $jcaughtN74392
            $error_ = 'Failed to view order table'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'setOrderStatus(newStatus)', $e)
            }
            return $error_
            } else {
                throw $jcaughtN74392
            }
        }
        return $null
    }
}


