# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.inventory.order.status

class OrderStatusEmail : JObject {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $abeClientInformation = $null
    [object] $orderHistory = $null
    [object] $storeFrontInterface = $null
    [object] $user = $null

    [void] initFields_OrderStatusEmail() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_OrderStatusEmail_2($abeClientInformation_l, $orderHistory_l) {
        $this.jinit_JObject_0()
        $this.initFields_OrderStatusEmail()
        $this.abeClientInformation = $abeClientInformation_l
        $this.orderHistory = $orderHistory_l
        $storeName = $orderHistory_l.getStoreName_0()
        $this.storeFrontInterface = [StoreFrontFactory]::getInstance_1($storeName)
        $this.user = [UserEntityFactory]::getInstance_0().getUser_1($orderHistory_l.getUserName_0())
        return $this
    }
    [void] process_0() {
        $this.notifyStoreAdmin_0()
        $this.notifyUser_0()
    }
    [void] notifyStoreAdmin_0() {
        try {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().EMAILLOGGING)) {
                $this.logUtil.putF_3('Order Email', $this, 'emailStoreAdmin')
            }
            $adminEmailSubject = (('Order ' + $this.orderHistory.getStatus_0()) + ' Attempt')
            $adminEmailTextBody = ((('Order attempt: ' + $this.orderHistory.getId_0()) + ' Preprocessing by: ') + $this.user.getUserName_0())
            $adminBasicEmailInfo = [AdminEmailInfo]::new().jinit_AdminEmailInfo_2($adminEmailSubject, $adminEmailTextBody)
            $storeAdminBasicEmailInfo = [StoreEmailInfo]::new().jinit_StoreEmailInfo_3($this.storeFrontInterface, $adminEmailSubject, $adminEmailTextBody)
            $storeAdminEmailInfo = [EmailInfo]::new().jinit_EmailInfo_1($storeAdminBasicEmailInfo)
            $adminEmailInfo = [EmailInfo]::new().jinit_EmailInfo_1($adminBasicEmailInfo)
            $userEmailEventNameData = [UserEmailEventNameData]::getInstance_1($this.orderHistory.getStatus_0())
            $adminUserEmailEventHandler = [AdminUserEmailEventHandlerSingletons]::getInstance_0().getInstance_2($this.abeClientInformation, $userEmailEventNameData)
            $storeAdminUserEmailEventHandler = [StoreAdminUserEmailEventHandlerSingletons]::getInstance_0().getInstance_3($userEmailEventNameData, $this.abeClientInformation, $this.storeFrontInterface)
            $storeAdminUserEmailEventHandler.receiveEmailInfo_2($userEmailEventNameData, $storeAdminEmailInfo)
            $adminUserEmailEventHandler.receiveEmailInfo_2($userEmailEventNameData, $adminEmailInfo)
        } catch {
            $jcaughtN74657 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN74657, [Exception])) {
                $e = $jcaughtN74657
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().EMAILLOGGINGERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'emailAdmin', $e)
            }
            } else {
                throw $jcaughtN74657
            }
        }
    }
    [void] notifyUser_0() {
        try {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().EMAILLOGGING)) {
                $this.logUtil.putF_3('Email User', $this, 'notifyUser()')
            }
            $subject = (('Order ' + $this.orderHistory.getStatus_0()) + ' Attempt')
            $textBody = ((('Order attempt: ' + $this.orderHistory.getId_0()) + ' Preprocessing by: ') + $this.user.getUserName_0())
            $basicEmailInfo = [StoreEmailInfo]::new().jinit_StoreEmailInfo_3($this.storeFrontInterface, $subject, $textBody)
            $emailInfo = [EmailInfo]::new().jinit_EmailInfo_1($basicEmailInfo)
            $userEmailEventNameData = [UserEmailEventNameData]::getInstance_1($this.orderHistory.getStatus_0())
            $userEmailEventHandler = [UserEmailEventHandlerSingletons]::getInstance_0().getInstance_3($this.abeClientInformation, $userEmailEventNameData, $this.user)
            $userEmailEventHandler.receiveEmailInfo_2($userEmailEventNameData, $emailInfo)
        } catch {
            $jcaughtN75663 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN75663, [Exception])) {
                $e = $jcaughtN75663
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().EMAILLOGGINGERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'notifyUser', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN75663
            }
        }
    }
}


