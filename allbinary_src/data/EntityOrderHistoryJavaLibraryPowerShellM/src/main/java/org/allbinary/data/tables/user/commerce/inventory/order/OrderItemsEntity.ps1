# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.commerce.inventory.order

class OrderItemsEntity : AbSqlBean {
    static [string] $jinterfaces = ' OrderItemsEntityInterface '
    [object] $logUtil = $null
    [object] $basicItemData = $null
    [object] $tableName = $null

    [void] initFields_OrderItemsEntity() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.basicItemData = [BasicItemData]::getInstance_0()
        $this.tableName = 'orderitems'
    }
    [object] jinit_OrderItemsEntity_0() {
        $this.jinit_AbSqlBean_1([HistoryDbInitInfo]::new().jinit_HistoryDbInitInfo_0())
        $this.initFields_OrderItemsEntity()
        $this.setTableName_1($this.tableName)
        return $this
    }
    [void] insert_2($userName, $order) {
        $vector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        try {
            $basket = $order.getBasket_0()
            $items = $basket.getIds_0()
            $ZERO_STRING = [TableDataFactory]::getInstance_0().ZERO_STRING
            $EMPTY_STRING = [StringUtil]::getInstance_0().EMPTY_STRING
            $inventoryEntity = [InventoryEntityFactory]::getInstance_0().getInventoryEntityInstance_0()
            $itemsArray = $items.toArray_0()
            $itemsSize = $itemsArray.Length
            $i = 0
            for (; ($i -lt $itemsSize); $i++) {
                $item = $itemsArray[$i]
                $itemInterface = $inventoryEntity.getItem_1($item)
                $vector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
                $vector.add_1([OrderItemIdGenerator]::new().jinit_OrderItemIdGenerator_0().getNext_0())
                $vector.add_1($order.getId_0())
                $vector.add_1([TableDataFactory]::getInstance_0().INTEGER_MAX_VALUE_STRING)
                $vector.add_1($userName)
                $vector.add_1($order.getStoreName_0())
                $vector.add_1($itemInterface.getId_0())
                $vector.add_1($basket.getNumberOf_1($item).toString_0())
                $vector.add_1($itemInterface.getNewOrUsed_0())
                $vector.add_1($itemInterface.getSummary_0())
                $vector.add_1($itemInterface.getDistributor_0())
                $vector.add_1($itemInterface.getIdUsedByDistributor_0())
                $vector.add_1($itemInterface.getProducedBy_0())
                $vector.add_1($itemInterface.getProductionDate_0())
                $vector.add_1($itemInterface.getStartProductionDate_0())
                $vector.add_1($itemInterface.getDescription_0())
                $vector.add_1($itemInterface.getKeywords_0())
                $vector.add_1($itemInterface.getCategory_0())
                $vector.add_1($itemInterface.getType_0())
                $vector.add_1($itemInterface.getSmallImage_0())
                $vector.add_1($itemInterface.getMediumImage_0())
                $vector.add_1($itemInterface.getLargeImage_0())
                $vector.add_1($itemInterface.getWeight_0())
                $vector.add_1($itemInterface.getPrice_0().toString_0())
                $vector.add_1($itemInterface.getComment_0())
                $vector.add_1($itemInterface.getCustoms_0())
                $vector.add_1($itemInterface.getDownloads_0())
                $vector.add_1($EMPTY_STRING)
                $vector.add_1($EMPTY_STRING)
                $vector.add_1($EMPTY_STRING)
                $vector.add_1($EMPTY_STRING)
                $vector.add_1($EMPTY_STRING)
                $vector.add_1($EMPTY_STRING)
                $vector.add_1($EMPTY_STRING)
                $vector.add_1($EMPTY_STRING)
                $vector.add_1($EMPTY_STRING)
                $vector.add_1($EMPTY_STRING)
                $vector.add_1($EMPTY_STRING)
                $vector.add_1($EMPTY_STRING)
                $vector.add_1($EMPTY_STRING)
                $vector.add_1($ZERO_STRING)
                $vector.add_1($ZERO_STRING)
                $vector.add_1($ZERO_STRING)
                $vector.add_1($ZERO_STRING)
                $this.insert_1($vector)
            }
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.putF_3(('Command Success Added: ' + [JR]::str($items.size_0())), $this, $this.INSERT)
            }
        } catch {
            $jcaughtN79102 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN79102, [Exception])) {
                $e = $jcaughtN79102
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.put_4(('Command Failed: ' + $vector.toString_0()), $this, $this.INSERT, $e)
            }
            } else {
                throw $jcaughtN79102
            }
        }
    }
    [void] setStatus_3($orderId, $groupId, $status) {
        try {
            $whereHashMap = [StdUtil]::getInstance_0().createHashMap_0()
            $updateHashMap = [StdUtil]::getInstance_0().createHashMap_0()
            $whereHashMap.put_2([OrderData]::ID, $orderId)
            $whereHashMap.put_2([ShippingMethodData]::GROUP, $groupId)
            $updateHashMap.put_2([OrderHistoryData]::STATUS, $status)
            ([AbSqlBean]$this).updateWhere_2($whereHashMap, $updateHashMap)
        } catch {
            $jcaughtN81628 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN81628, [Exception])) {
                $e = $jcaughtN81628
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, 'setStatus', $e)
            }
            } else {
                throw $jcaughtN81628
            }
        }
    }
    [object] isEverythingShipped_1($orderId) {
        try {
            $itemStatusVector = ([AbSqlBean]$this).getColumnWhere_3([OrderHistoryData]::STATUS, [OrderData]::ID, $orderId)
            $size = $itemStatusVector.size_0()
            $index = 0
            for (; ($index -lt $size); $index++) {
                $status = $itemStatusVector.get_1($index)
                if (($status.compareTo_1([OrderHistoryData]::SHIPPED) -ne 0)) {
                    return $false
                }
            }
            return $true
        } catch {
            $jcaughtN82152 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN82152, [Exception])) {
                $e = $jcaughtN82152
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, 'isEverythingShipped', $e)
            }
            return $false
            } else {
                throw $jcaughtN82152
            }
        }
        return $null
    }
    [object] getBasketReview_1($orderId) {
        try {
            $basketReview = [BasketReview]::new().jinit_BasketReview_0()
            $keyValues = [StdUtil]::getInstance_0().createHashMap_0()
            $keyValues.put_2([OrderData]::ID, $orderId)
            $items = ([AbSqlBean]$this).getRows_1($keyValues)
            $entryData = [EntryData]::getInstance_0()
            if (((-not [JR]::isNull($items)) -and ($items.size_0() -gt 0))) {
                $EMPTY_STRING = [StringUtil]::getInstance_0().EMPTY_STRING
                $itemsArray = $items.toArray_0()
                $itemsSize = $itemsArray.Length
                $i = 0
                for (; ($i -lt $itemsSize); $i++) {
                    $itemHashMap = $itemsArray[$i]
                    $itemHashMap.put_2($this.basicItemData.INBASKETS, $EMPTY_STRING)
                    $itemHashMap.put_2($entryData.ENABLE, $EMPTY_STRING)
                    $itemHashMap.put_2($entryData.TIMECREATED, $EMPTY_STRING)
                    $itemHashMap.put_2($entryData.LASTMODIFIED, $EMPTY_STRING)
                    $itemHashMap.put_2($this.basicItemData.GROUPS, $EMPTY_STRING)
                    $itemHashMap.put_2($this.basicItemData.OPTIONS, $EMPTY_STRING)
                    $itemHashMap.put_2($this.basicItemData.PERMISSIONS, $EMPTY_STRING)
                    $itemHashMap.put_2($this.basicItemData.SPECIALS, $EMPTY_STRING)
                    $item = [Item]::new().jinit_Item_1($itemHashMap)
                    $basketReview.addItem_1($item)
                }
                return $basketReview
            } else {
                return $null
            }
        } catch {
            $jcaughtN82715 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN82715, [Exception])) {
                $e = $jcaughtN82715
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, 'getBasketReview', $e)
            }
            return $null
            } else {
                throw $jcaughtN82715
            }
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
        $stringBuffer.append_1([ShippingMethodData]::GROUP)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        $stringBuffer.append_1([UserData]::USERNAME)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1([StoreFrontData]::getInstance_0().NAME)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1($this.basicItemData.ID)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1($this.basicItemData.NUMBER)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1($this.basicItemData.NEWORUSED)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1($this.basicItemData.SUMMARY)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1($this.basicItemData.DISTRIBUTOR)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1($this.basicItemData.IDUSEDBYDISTRIBUTOR)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1($this.basicItemData.PRODUCEDBY)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1($this.basicItemData.PRODUCTIONDATE)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1($this.basicItemData.STARTPRODUCTIONDATE)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1($this.basicItemData.DESCRIPTION)
        $stringBuffer.append_1($this.sqlTypeStrings.BLOB_NOT_NULL)
        $stringBuffer.append_1($this.basicItemData.KEYWORDS)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1($this.basicItemData.CATEGORY)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1($this.basicItemData.TYPE)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1($this.basicItemData.SMALLIMAGE)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1($this.basicItemData.MEDIUMIMAGE)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1($this.basicItemData.LARGEIMAGE)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1($this.basicItemData.WEIGHT)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1($this.basicItemData.PRICE)
        $stringBuffer.append_1(' VARCHAR(20) NOT NULL,')
        $stringBuffer.append_1($this.basicItemData.COMMENT)
        $stringBuffer.append_1($this.sqlTypeStrings.BLOB_NOT_NULL)
        $stringBuffer.append_1($this.basicItemData.CUSTOMS)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        $stringBuffer.append_1($this.basicItemData.DOWNLOADS)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        $stringBuffer.append_1([ShippingMethodData]::COST)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1([OrderHistoryData]::TAX)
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
        $stringBuffer.append_1($entryData.SPECIAL)
        $stringBuffer.append_1(' VARCHAR(255) ,')
        $stringBuffer.append_1([OrderHistoryData]::STATUS)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1([OrderHistoryData]::CANCELINFO)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1([OrderHistoryData]::CANCELTYPE)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1([OrderHistoryData]::SHIPPEDDATE)
        $stringBuffer.append_1(' BIGINT(19) UNSIGNED ,')
        $stringBuffer.append_1([OrderHistoryData]::ORDERDATE)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        $stringBuffer.append_1([OrderHistoryData]::TRANSDATE)
        $stringBuffer.append_1(' BIGINT(19) UNSIGNED ,')
        $stringBuffer.append_1([OrderHistoryData]::CANCELDATE)
        $stringBuffer.append_1(' BIGINT(19) UNSIGNED ,')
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
    [void] insert_1($values) {
        ([AbSqlBean]$this).insert_1($values)
    }
}


