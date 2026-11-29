# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.commerce.inventory.order

class OrderHistoryEntity : AbSqlBean {
    static [string] $jinterfaces = ' OrderHistoryEntityInterface '
    [object] $logUtil = $null
    [object] $tableName = $null

    [void] initFields_OrderHistoryEntity() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.tableName = 'orderhistory'
    }
    [object] jinit_OrderHistoryEntity_0() {
        $this.jinit_AbSqlBean_1([HistoryDbInitInfo]::new().jinit_HistoryDbInitInfo_0())
        $this.initFields_OrderHistoryEntity()
        $this.setTableName_1($this.tableName)
        return $this
    }
    [void] insert_2($userName, $order) {
        $vector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        try {
            $paymentInterface = [PaymentEntity]::new().jinit_PaymentEntity_0().getDefault_1($userName)
            $billingAddress = [BillingAddressesEntity]::new().jinit_BillingAddressesEntity_1($userName).getDefault_0()
            $shippingAddress = [ShippingAddressesEntity]::new().jinit_ShippingAddressesEntity_1($userName).getDefault_0()
            $abeClientInformation = [ServiceClientInformationInterfaceFactory]::getInstance_0()
            $storeFrontInterface = [StoreFrontFactory]::getInstance_1($order.getStoreName_0())
            $shippingInterface = [ShippingMethods]::new().jinit_ShippingMethods_2($abeClientInformation, $storeFrontInterface).getShippingInterface_1($order.getShippingMethod_0())
            $shippingCost = $shippingInterface.getCost_1($order)
            $basketInterface = $order.getBasket_0()
            $subTotal = $basketInterface.getSubTotal_0()
            $taxRate = [TaxFactory]::getInstance_0().getInstance_2($abeClientInformation, $storeFrontInterface).getTaxRate_2($shippingAddress, $storeFrontInterface)
            $tax = [Money]::new().jinit_Money_0()
            $total = [Money]::new().jinit_Money_0()
            $total.add_1($shippingCost.toString_0())
            $total.add_1($subTotal.toString_0())
            $tax.add_1($total.toString_0())
            $tax.multiply_1($taxRate)
            $total.add_1($tax.toString_0())
            $empty = [StringUtil]::getInstance_0().EMPTY_STRING
            $vector.add_1([OrderHistoryIdGenerator]::new().jinit_OrderHistoryIdGenerator_0().getNext_0())
            $ZERO = [TableDataFactory]::getInstance_0().ZERO_STRING
            $vector.add_1($order.getId_0())
            $vector.add_1($userName)
            $vector.add_1($order.getStoreName_0())
            $calendar = [Calendar]::getInstance_0()
            $time = [JString]::newString_1($calendar.getTimeInMillis_0().toString_0())
            $vector.add_1($ZERO)
            $vector.add_1($time)
            $vector.add_1($ZERO)
            $vector.add_1($ZERO)
            $vector.add_1([OrderHistoryData]::PREPROCESSING)
            $vector.add_1($order.getPaymentMethod_0())
            if ((-not [JR]::isNull($paymentInterface))) {
                $vector.add_1($paymentInterface.getName_0())
                $vector.add_1($paymentInterface.getType_0())
                $vector.add_1($paymentInterface.getExpiration_0())
                $random = [Random]::new().jinit_Random_0().nextInt_1([SuperCrypt]::KEYMAX)
                $vector.add_1([SuperCrypt]::new().jinit_SuperCrypt_1($random).encrypt_1($paymentInterface.getNumber_0()))
                $vector.add_1($random.toString_0())
            } else {
                $vector.add_1($empty)
                $vector.add_1($empty)
                $vector.add_1($empty)
                $vector.add_1($empty)
                $vector.add_1($ZERO)
            }
            if ((-not [JR]::isNull($billingAddress))) {
                $vector.add_1($billingAddress.getName_0())
                $vector.add_1($billingAddress.getStreet_0())
                $vector.add_1($billingAddress.getCity_0())
                $vector.add_1($billingAddress.getState_0())
                $vector.add_1($billingAddress.getCode_0())
                $vector.add_1($billingAddress.getCountry_0())
            } else {
                $vector.add_1($empty)
                $vector.add_1($empty)
                $vector.add_1($empty)
                $vector.add_1($empty)
                $vector.add_1($empty)
                $vector.add_1($empty)
            }
            if ((-not [JR]::isNull($shippingAddress))) {
                $vector.add_1($shippingAddress.getName_0())
                $vector.add_1($shippingAddress.getStreet_0())
                $vector.add_1($shippingAddress.getCity_0())
                $vector.add_1($shippingAddress.getState_0())
                $vector.add_1($shippingAddress.getCode_0())
                $vector.add_1($shippingAddress.getCountry_0())
            } else {
                $vector.add_1($empty)
                $vector.add_1($empty)
                $vector.add_1($empty)
                $vector.add_1($empty)
                $vector.add_1($empty)
                $vector.add_1($empty)
            }
            $vector.add_1($order.getShippingMethod_0())
            $vector.add_1($subTotal.toString_0())
            $vector.add_1($shippingCost.toString_0())
            $vector.add_1($tax.toString_0())
            $vector.add_1($total.toString_0())
            $vector.add_1($order.getSpecial_0())
            $vector.add_1($order.getUserComments_0())
            $vector.add_1($order.getUserCancelComments_0())
            $vector.add_1($order.getStoreComments_0())
            $vector.add_1($order.getStoreCancelComments_0())
            $this.insert_1($vector)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.putF_3($this.commonStrings.SUCCESS, $this, $this.INSERT)
            }
        } catch {
            $jcaughtN80714 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN80714, [Exception])) {
                $e = $jcaughtN80714
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.put_4(('Command Failed: ' + [JR]::str($vector)), $this, $this.INSERT, $e)
            }
            } else {
                throw $jcaughtN80714
            }
        }
    }
    [void] insert_1($values) {
        try {
            ([AbSqlBean]$this).insert_1($values)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.putF_3($this.commonStrings.SUCCESS, $this, $this.INSERT)
            }
        } catch {
            $jcaughtN84427 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN84427, [Exception])) {
                $e = $jcaughtN84427
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, $this.INSERT, $e)
            }
            } else {
                throw $jcaughtN84427
            }
        }
    }
    [void] setStatus_2($orderId, $status) {
        try {
            $calendar = [Calendar]::getInstance_0()
            $time = [JString]::newString_1($calendar.getTimeInMillis_0().toString_0())
            $updateHashMap = [StdUtil]::getInstance_0().createHashMap_0()
            $updateHashMap.put_2([OrderHistoryData]::STATUS, $status)
            if (($status.compareTo_1([OrderHistoryData]::CANCELLED) -eq 0)) {
                $updateHashMap.put_2([OrderHistoryData]::CANCELDATE, $time)
            } elseif (($status.compareTo_1([OrderHistoryData]::SHIPPED) -eq 0)) {
                $updateHashMap.put_2([OrderHistoryData]::SHIPPEDDATE, $time)
            }
            ([AbSqlBean]$this).updateWhere_3([OrderData]::ID, $orderId, $updateHashMap)
        } catch {
            $jcaughtN84784 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN84784, [Exception])) {
                $e = $jcaughtN84784
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, 'setStatus', $e)
            }
            } else {
                throw $jcaughtN84784
            }
        }
    }
    [void] setPaymentMethod_2($orderId, $paymentMethod) {
        try {
            $calendar = [Calendar]::getInstance_0()
            $time = [JString]::newString_1($calendar.getTimeInMillis_0().toString_0())
            $updateHashMap = [StdUtil]::getInstance_0().createHashMap_0()
            $updateHashMap.put_2([PaymentData]::METHOD, $paymentMethod)
            $updateHashMap.put_2([OrderHistoryData]::TRANSDATE, $time)
            ([AbSqlBean]$this).updateWhere_3([OrderData]::ID, $orderId, $updateHashMap)
        } catch {
            $jcaughtN85486 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN85486, [Exception])) {
                $e = $jcaughtN85486
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, 'setPaymentMethod', $e)
            }
            } else {
                throw $jcaughtN85486
            }
        }
    }
    [object] getStoreOrders_1($storeFrontInterface) {
        $orderReviewVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $whereHashMap = [StdUtil]::getInstance_0().createHashMap_0()
        $whereHashMap.put_2([StoreFrontData]::getInstance_0().NAME, $storeFrontInterface.getName_0())
        $orderHashMapVector = ([AbSqlBean]$this).getRows_1($whereHashMap)
        $size = $orderHashMapVector.size_0()
        $i = 0
        for (; ($i -lt $size); $i++) {
            $orderReviewHashMap = $orderHashMapVector.get_1($i)
            $orderReview = [OrderHistory]::new().jinit_OrderHistory_2([Basket]::new().jinit_Basket_0(), $orderReviewHashMap)
            $orderReviewVector.add_1($orderReview)
        }
        return $orderReviewVector
        return $null
    }
    [object] getOrders_1($userName) {
        $orderReviewVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $whereHashMap = [StdUtil]::getInstance_0().createHashMap_0()
        $whereHashMap.put_2([UserData]::USERNAME, $userName)
        $orderHashMapVector = ([AbSqlBean]$this).getRows_1($whereHashMap)
        $size = $orderHashMapVector.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $orderReviewHashMap = $orderHashMapVector.get_1($index)
            $orderReview = [OrderHistory]::new().jinit_OrderHistory_2([Basket]::new().jinit_Basket_0(), $orderReviewHashMap)
            $orderReviewVector.add_1($orderReview)
        }
        return $orderReviewVector
        return $null
    }
    [object] getOrders_3($status, $fromDate, $toDate) {
        $orderReviewVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $whereHashMap = [StdUtil]::getInstance_0().createHashMap_0()
        $whereHashMap.put_2([OrderHistoryData]::STATUS, $status)
        $orderHashMapVector = ([AbSqlBean]$this).getRowsWhereBetween_4($whereHashMap, [OrderHistoryData]::ORDERDATE, $fromDate, $toDate)
        $size = $orderHashMapVector.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $orderReviewHashMap = $orderHashMapVector.get_1($index)
            $orderReview = [OrderHistory]::new().jinit_OrderHistory_2([Basket]::new().jinit_Basket_0(), $orderReviewHashMap)
            $orderReviewVector.add_1($orderReview)
        }
        return $orderReviewVector
        return $null
    }
    [object] getOrders_2($fromDate, $toDate) {
        $orderReviewVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $orderHashMapVector = ([AbSqlBean]$this).getRowsWhereBetween_3([OrderHistoryData]::ORDERDATE, $fromDate, $toDate)
        $size = $orderHashMapVector.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $orderReviewHashMap = $orderHashMapVector.get_1($index)
            $orderReview = [OrderHistory]::new().jinit_OrderHistory_2([Basket]::new().jinit_Basket_0(), $orderReviewHashMap)
            $orderReviewVector.add_1($orderReview)
        }
        return $orderReviewVector
        return $null
    }
    [object] getOrder_1($id) {
        $whereHashMap = [StdUtil]::getInstance_0().createHashMap_0()
        $whereHashMap.put_2([OrderData]::ID, $id)
        $orderReviewHashMap = ([AbSqlBean]$this).getRow_1($whereHashMap)
        if ((-not [JR]::isNull($orderReviewHashMap))) {
            $orderHistory = [OrderHistory]::new().jinit_OrderHistory_2([Basket]::new().jinit_Basket_0(), $orderReviewHashMap)
            return $orderHistory
        } else {
            return $null
        }
        return $null
    }
    [object] createTableStatement_0() {
        $entryData = [EntryData]::getInstance_0()
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1('CREATE TABLE ')
        $stringBuffer.append_1($this.tableName)
        $stringBuffer.append_1(' (')
        $stringBuffer.append_1($entryData.ID)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        $stringBuffer.append_1([OrderData]::ID)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        $stringBuffer.append_1([UserData]::USERNAME)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1([StoreFrontData]::getInstance_0().NAME)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1([OrderHistoryData]::SHIPPEDDATE)
        $stringBuffer.append_1(' BIGINT(19) UNSIGNED ,')
        $stringBuffer.append_1([OrderHistoryData]::ORDERDATE)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        $stringBuffer.append_1([OrderHistoryData]::TRANSDATE)
        $stringBuffer.append_1(' BIGINT(19) UNSIGNED ,')
        $stringBuffer.append_1([OrderHistoryData]::CANCELDATE)
        $stringBuffer.append_1(' BIGINT(19) UNSIGNED ,')
        $stringBuffer.append_1([OrderHistoryData]::STATUS)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1([PaymentData]::METHOD)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1([PaymentData]::NAME)
        $stringBuffer.append_1(' VARCHAR(255) ,')
        $stringBuffer.append_1([PaymentData]::TYPE)
        $stringBuffer.append_1(' VARCHAR(255) ,')
        $stringBuffer.append_1([PaymentData]::EXPIRATION)
        $stringBuffer.append_1(' VARCHAR(255) ,')
        $stringBuffer.append_1([PaymentData]::NUMBER)
        $stringBuffer.append_1(' VARCHAR(255) ,')
        $stringBuffer.append_1($entryData.ENCRYPTION)
        $stringBuffer.append_1(' BIGINT(19) UNSIGNED ,')
        $stringBuffer.append_1([BillingAddressData]::NAME)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1([BillingAddressData]::STREET)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1([BillingAddressData]::CITY)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1([BillingAddressData]::STATE)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1([BillingAddressData]::CODE)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1([BillingAddressData]::COUNTRY)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1([ShippingAddressData]::NAME)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1([ShippingAddressData]::STREET)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1([ShippingAddressData]::CITY)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1([ShippingAddressData]::STATE)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1([ShippingAddressData]::CODE)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1([ShippingAddressData]::COUNTRY)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1([ShippingMethodData]::NAME)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1([OrderHistoryData]::SUBTOTAL)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1([OrderHistoryData]::SHIPPINGCOST)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1([OrderHistoryData]::TAX)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1([OrderHistoryData]::TOTAL)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1($entryData.SPECIAL)
        $stringBuffer.append_1(' VARCHAR(255) ,')
        $stringBuffer.append_1([OrderData]::CUSTOMERCOMMENT)
        $stringBuffer.append_1($this.sqlTypeStrings.BLOB_NOT_NULL)
        $stringBuffer.append_1([OrderData]::CUSTOMERCANCELCOMMENT)
        $stringBuffer.append_1($this.sqlTypeStrings.BLOB_NOT_NULL)
        $stringBuffer.append_1([OrderData]::STORECOMMENT)
        $stringBuffer.append_1($this.sqlTypeStrings.BLOB_NOT_NULL)
        $stringBuffer.append_1([OrderData]::STORECANCELCOMMENT)
        $stringBuffer.append_1($this.sqlTypeStrings.BLOB_NOT_NULL)
        $stringBuffer.append_1('PRIMARY KEY(')
        $stringBuffer.append_1($entryData.ID)
        $stringBuffer.append_1(') )')
        return $stringBuffer.toString_0()
        return $null
    }
    [object] createTable_0() {
        return ([AbSqlBean]$this).createTable_1($this.createTableStatement_0())
        return $null
    }
    [object] dropTable_0() {
        return ([AbSqlBean]$this).dropTable_0()
        return $null
    }
    [void] update_2($whereHashMap, $orderHashMap) {
        try {
            $this.updateWhere_2($whereHashMap, $orderHashMap)
        } catch {
            $jcaughtN91819 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN91819, [Exception])) {
                $e = $jcaughtN91819
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN91819
            }
        }
    }
}


