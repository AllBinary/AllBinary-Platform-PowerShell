# Generated Code Do Not Modify
# package admin.taghelpers

class OrderItemsRequestHelper : TagHelper {
    [object] $logUtil = $null
    [object] $request = $null
    [object] $id = $null
    [object] $groupId = $null
    [object] $status = $null

    [void] initFields_OrderItemsRequestHelper() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_OrderItemsRequestHelper_2($hashMap, $pageContext) {
        $this.jinit_TagHelper_0()
        $this.initFields_OrderItemsRequestHelper()
        $this.request = $pageContext.getRequest_0()
        $this.getFormData_0()
        return $this
    }
    [void] getFormData_0() {
        $this.id = $this.request.getParameter_1([OrderData]::ID)
        $this.groupId = $this.request.getParameter_1([ShippingMethodData]::GROUP)
        $this.status = $this.request.getParameter_1([OrderHistoryData]::STATUS)
    }
    [object] setOrderStatus_1($newStatus) {
        try {
            if (([JR]::isNull($newStatus))) {
                $newStatus = $this.status
            }
            $success = ('Status successfully set to: ' + $newStatus)
            [OrderItemsEntityFactory]::getInstance_0().setStatus_3($this.id, $this.groupId, $newStatus)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'setOrderStatus(newStatus)')
            }
            return $success
        } catch {
            $jcaughtN69828 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69828, [Exception])) {
                $e = $jcaughtN69828
            $error_ = 'Failed to view order table'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'setOrderStatus(newStatus)', $e)
            }
            return $error_
            } else {
                throw $jcaughtN69828
            }
        }
        return $null
    }
    [object] setOrderStatus_0() {
        try {
            $success = ('Status successfully set to: ' + $this.status)
            [OrderItemsEntityFactory]::getInstance_0().setStatus_3($this.id, $this.groupId, $this.status)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'setOrderStatus(newStatus)')
            }
            return $success
        } catch {
            $jcaughtN70353 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70353, [Exception])) {
                $e = $jcaughtN70353
            $error_ = 'Failed to view order table'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'setOrderStatus(newStatus)', $e)
            }
            return $error_
            } else {
                throw $jcaughtN70353
            }
        }
        return $null
    }
}


