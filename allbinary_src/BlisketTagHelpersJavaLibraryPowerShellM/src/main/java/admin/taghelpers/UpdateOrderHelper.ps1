# Generated Code Do Not Modify
# package admin.taghelpers

class UpdateOrderHelper : TagHelper {
    [object] $logUtil = $null
    [object] $request = $null
    [object] $entryId = $null
    [object] $orderId = $null
    [object] $userName = $null
    [object] $storeName = $null
    [object] $shipDate = $null
    [object] $orderDate = $null
    [object] $transDate = $null
    [object] $cancelDate = $null
    [object] $status = $null
    [object] $paymentMethod = $null
    [object] $name = $null
    [object] $type = $null
    [object] $expiration = $null
    [object] $number = $null
    [object] $encryption = $null
    [object] $billingName = $null
    [object] $billingStreet = $null
    [object] $billingCity = $null
    [object] $billingState = $null
    [object] $billingCode = $null
    [object] $billingCountry = $null
    [object] $shippingName = $null
    [object] $shippingStreet = $null
    [object] $shippingCity = $null
    [object] $shippingState = $null
    [object] $shippingCode = $null
    [object] $shippingCountry = $null
    [object] $shippingMethodName = $null
    [object] $subTotal = $null
    [object] $shippingCost = $null
    [object] $tax = $null
    [object] $total = $null
    [object] $special = $null
    [object] $userComment = $null
    [object] $userCancelComment = $null
    [object] $storeComment = $null
    [object] $storeCancelComment = $null

    [void] initFields_UpdateOrderHelper() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_UpdateOrderHelper_2($hashMap, $pageContext) {
        $this.jinit_TagHelper_0()
        $this.initFields_UpdateOrderHelper()
        $this.request = $pageContext.getRequest_0()
        $this.getFormData_0()
        return $this
    }
    [void] getFormData_0() {
        $this.entryId = $this.request.getParameter_1([EntryData]::getInstance_0().ID)
        $this.orderId = $this.request.getParameter_1([OrderData]::ID)
        $this.userName = $this.request.getParameter_1([UserData]::USERNAME)
        $this.storeName = $this.request.getParameter_1([StoreFrontData]::getInstance_0().NAME)
        $this.shipDate = $this.request.getParameter_1([OrderHistoryData]::SHIPPEDDATE)
        $this.orderDate = $this.request.getParameter_1([OrderHistoryData]::ORDERDATE)
        $this.transDate = $this.request.getParameter_1([OrderHistoryData]::TRANSDATE)
        $this.cancelDate = $this.request.getParameter_1([OrderHistoryData]::CANCELDATE)
        $this.status = $this.request.getParameter_1([OrderHistoryData]::STATUS)
        $this.paymentMethod = $this.request.getParameter_1([PaymentData]::METHOD)
        $this.name = $this.request.getParameter_1([PaymentData]::NAME)
        $this.type = $this.request.getParameter_1([PaymentData]::TYPE)
        $this.expiration = $this.request.getParameter_1([PaymentData]::EXPIRATION)
        $this.number = $this.request.getParameter_1([PaymentData]::NUMBER)
        $this.encryption = $this.request.getParameter_1([EntryData]::getInstance_0().ENCRYPTION)
        $this.billingName = $this.request.getParameter_1([BillingAddressData]::NAME)
        $this.billingStreet = $this.request.getParameter_1([BillingAddressData]::STREET)
        $this.billingCity = $this.request.getParameter_1([BillingAddressData]::CITY)
        $this.billingState = $this.request.getParameter_1([BillingAddressData]::STATE)
        $this.billingCode = $this.request.getParameter_1([BillingAddressData]::CODE)
        $this.billingCountry = $this.request.getParameter_1([BillingAddressData]::COUNTRY)
        $this.shippingName = $this.request.getParameter_1([ShippingAddressData]::NAME)
        $this.shippingStreet = $this.request.getParameter_1([ShippingAddressData]::STREET)
        $this.shippingCity = $this.request.getParameter_1([ShippingAddressData]::CITY)
        $this.shippingState = $this.request.getParameter_1([ShippingAddressData]::STATE)
        $this.shippingCode = $this.request.getParameter_1([ShippingAddressData]::CODE)
        $this.shippingCountry = $this.request.getParameter_1([ShippingAddressData]::COUNTRY)
        $this.shippingMethodName = $this.request.getParameter_1([ShippingMethodData]::NAME)
        $this.subTotal = $this.request.getParameter_1([OrderHistoryData]::SUBTOTAL)
        $this.shippingCost = $this.request.getParameter_1([OrderHistoryData]::SHIPPINGCOST)
        $this.tax = $this.request.getParameter_1([OrderHistoryData]::TAX)
        $this.total = $this.request.getParameter_1([OrderHistoryData]::TOTAL)
        $this.special = $this.request.getParameter_1([EntryData]::getInstance_0().SPECIAL)
        $this.userComment = $this.request.getParameter_1([OrderData]::CUSTOMERCOMMENT)
        $this.userCancelComment = $this.request.getParameter_1([OrderData]::CUSTOMERCANCELCOMMENT)
        $this.storeComment = $this.request.getParameter_1([OrderData]::STORECOMMENT)
        $this.storeCancelComment = $this.request.getParameter_1([OrderData]::STORECANCELCOMMENT)
    }
    [object] update_0() {
        try {
            $success = 'Successful update'
            $orderHashMap = [StdUtil]::getInstance_0().createHashMap_0()
            $whereHashMap = [StdUtil]::getInstance_0().createHashMap_0()
            $orderHashMap.put_2([EntryData]::getInstance_0().ID, $this.entryId)
            $orderHashMap.put_2([OrderData]::ID, $this.orderId)
            $orderHashMap.put_2([UserData]::USERNAME, $this.userName)
            $orderHashMap.put_2([StoreFrontData]::getInstance_0().NAME, $this.storeName)
            $orderHashMap.put_2([OrderHistoryData]::SHIPPEDDATE, $this.shipDate)
            $orderHashMap.put_2([OrderHistoryData]::ORDERDATE, $this.orderDate)
            $orderHashMap.put_2([OrderHistoryData]::TRANSDATE, $this.transDate)
            $orderHashMap.put_2([OrderHistoryData]::CANCELDATE, $this.cancelDate)
            $orderHashMap.put_2([OrderHistoryData]::STATUS, $this.status)
            $orderHashMap.put_2([PaymentData]::METHOD, $this.paymentMethod)
            $orderHashMap.put_2([PaymentData]::NAME, $this.name)
            $orderHashMap.put_2([PaymentData]::TYPE, $this.type)
            $orderHashMap.put_2([PaymentData]::EXPIRATION, $this.expiration)
            $orderHashMap.put_2([BillingAddressData]::NAME, $this.billingName)
            $orderHashMap.put_2([BillingAddressData]::STREET, $this.billingStreet)
            $orderHashMap.put_2([BillingAddressData]::CITY, $this.billingCity)
            $orderHashMap.put_2([BillingAddressData]::STATE, $this.billingState)
            $orderHashMap.put_2([BillingAddressData]::CODE, $this.billingCode)
            $orderHashMap.put_2([BillingAddressData]::COUNTRY, $this.billingCountry)
            $orderHashMap.put_2([ShippingAddressData]::NAME, $this.shippingName)
            $orderHashMap.put_2([ShippingAddressData]::STREET, $this.shippingStreet)
            $orderHashMap.put_2([ShippingAddressData]::CITY, $this.shippingCity)
            $orderHashMap.put_2([ShippingAddressData]::STATE, $this.shippingState)
            $orderHashMap.put_2([ShippingAddressData]::CODE, $this.shippingCode)
            $orderHashMap.put_2([ShippingAddressData]::COUNTRY, $this.shippingCountry)
            $orderHashMap.put_2([ShippingMethodData]::NAME, $this.shippingMethodName)
            $orderHashMap.put_2([OrderHistoryData]::SUBTOTAL, $this.subTotal)
            $orderHashMap.put_2([OrderHistoryData]::SHIPPINGCOST, $this.shippingCost)
            $orderHashMap.put_2([OrderHistoryData]::TAX, $this.tax)
            $orderHashMap.put_2([OrderHistoryData]::TOTAL, $this.total)
            $orderHashMap.put_2([EntryData]::getInstance_0().SPECIAL, $this.special)
            $orderHashMap.put_2([OrderData]::CUSTOMERCOMMENT, $this.userComment)
            $orderHashMap.put_2([OrderData]::CUSTOMERCANCELCOMMENT, $this.userCancelComment)
            $orderHashMap.put_2([OrderData]::STORECOMMENT, $this.storeComment)
            $orderHashMap.put_2([OrderData]::STORECANCELCOMMENT, $this.storeCancelComment)
            $whereHashMap.put_2([OrderData]::ID, $this.orderId)
            [OrderHistoryEntityFactory]::getInstance_0().update_2($whereHashMap, $orderHashMap)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'update()')
            }
            return $success
        } catch {
            $jcaughtN74867 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN74867, [Exception])) {
                $e = $jcaughtN74867
            $error_ = 'Failed to update order table'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'update()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN74867
            }
        }
        return $null
    }
}


