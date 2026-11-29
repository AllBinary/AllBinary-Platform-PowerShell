# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.commerce.inventory.item

class InventoryEntity : AbSqlBean {
    static [string] $jinterfaces = ' InventoryEntityInterface '
    [object] $logUtil = $null
    [object] $basicItemData = $null
    [object] $tableName = $null

    [void] initFields_InventoryEntity() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.basicItemData = [BasicItemData]::getInstance_0()
        $this.tableName = 'basicinventory'
    }
    [object] jinit_InventoryEntity_0() {
        $this.jinit_AbSqlBean_1([InventoryDbInitInfo]::new().jinit_InventoryDbInitInfo_0())
        $this.initFields_InventoryEntity()
        $this.setTableName_1($this.tableName)
        return $this
    }
    [void] insert_1($values) {
        try {
            ([AbSqlBean]$this).insert_1($values)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.putF_3($this.commonStrings.SUCCESS, $this, $this.INSERT)
            }
        } catch {
            $jcaughtN74952 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN74952, [Exception])) {
                $e = $jcaughtN74952
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, $this.INSERT, $e)
            }
            } else {
                throw $jcaughtN74952
            }
        }
    }
    [void] delete_1($value) {
        try {
            ([AbSqlBean]$this).deleteWhere_2($this.basicItemData.ID, $value)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.putF_3($this.commonStrings.SUCCESS, $this, $this.commonStrings.delete)
            }
        } catch {
            $jcaughtN75309 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN75309, [Exception])) {
                $e = $jcaughtN75309
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, $this.commonStrings.delete, $e)
            }
            } else {
                throw $jcaughtN75309
            }
        }
    }
    [object] getItems_1($storeFrontInterface) {
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
            $this.logUtil.putF_3(('Getting Items For: ' + $storeFrontInterface.getName_0()), $this, 'getItems')
        }
        $itemVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $keysAndValues = [StdUtil]::getInstance_0().createHashMap_0()
        $itemHashMapVector = ([AbSqlBean]$this).getRows_1($keysAndValues)
        $size = $itemHashMapVector.size_0()
        $i = 0
        for (; ($i -lt $size); $i++) {
            $itemHashMap = $itemHashMapVector.get_1($i)
            if ((-not [JR]::isNull($itemHashMap))) {
                $category = $itemHashMap.get_1($this.basicItemData.CATEGORY)
                if (((-not [StringValidationUtil]::getInstance_0().isEmpty_1($category)) -and $category.startsWith_1($storeFrontInterface.getCategoryPath_0()))) {
                    $itemVector.add_1([BasicItem]::new().jinit_BasicItem_1($itemHashMap))
                }
            }
        }
        return $itemVector
        return $null
    }
    [object] getItem_1($id) {
        $keysAndValues = [StdUtil]::getInstance_0().createHashMap_0()
        $keysAndValues.put_2($this.basicItemData.ID, $id)
        $itemHashMap = ([AbSqlBean]$this).getRow_1($keysAndValues)
        if ((-not [JR]::isNull($itemHashMap))) {
            return [BasicItem]::new().jinit_BasicItem_1($itemHashMap)
        } else {
            return $null
        }
        return $null
    }
    [object] getWeight_1($id) {
        return ([AbSqlBean]$this).getField_3($this.basicItemData.ID, $id, $this.basicItemData.WEIGHT)
        return $null
    }
    [object] createTableStatement_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($this.sqlStrings.CREATE_TABLE)
        $stringBuffer.append_1($this.tableName)
        $stringBuffer.append_1($this.sqlStrings.START)
        $stringBuffer.append_1($this.basicItemData.ID)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        $stringBuffer.append_1($this.basicItemData.NUMBER)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        $stringBuffer.append_1($this.basicItemData.INBASKETS)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        $stringBuffer.append_1($this.basicItemData.WEIGHT)
        $stringBuffer.append_1(' VARCHAR(20) NOT NULL,')
        $stringBuffer.append_1([EntryData]::getInstance_0().ENABLE)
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
        $stringBuffer.append_1([EntryData]::getInstance_0().LASTMODIFIED)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        $stringBuffer.append_1([EntryData]::getInstance_0().TIMECREATED)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        $stringBuffer.append_1($this.basicItemData.PRICE)
        $stringBuffer.append_1(' VARCHAR(20) NOT NULL,')
        $stringBuffer.append_1($this.basicItemData.COMMENT)
        $stringBuffer.append_1($this.sqlTypeStrings.BLOB_NOT_NULL)
        $stringBuffer.append_1($this.basicItemData.CUSTOMS)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        $stringBuffer.append_1($this.basicItemData.DOWNLOADS)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        $stringBuffer.append_1($this.basicItemData.GROUPS)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        $stringBuffer.append_1($this.basicItemData.OPTIONS)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        $stringBuffer.append_1($this.basicItemData.PERMISSIONS)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        $stringBuffer.append_1($this.basicItemData.SPECIALS)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        $stringBuffer.append_1($this.sqlStrings.PRIMARY_KEY)
        $stringBuffer.append_1($this.basicItemData.ID)
        $stringBuffer.append_1($this.sqlStrings.END)
        return $stringBuffer.toString_0()
        return $null
    }
    [object] createTable_0() {
        return ([AbSqlBean]$this).createTable_1($this.createTableStatement_0())
        return $null
    }
    [void] update_1($updatedValues) {
        ([AbSqlBean]$this).updateWhere_3($this.basicItemData.ID, $updatedValues.get_1($this.basicItemData.ID), $updatedValues)
    }
    [object] dropTable_0() {
        return ([AbSqlBean]$this).dropTable_0()
        return $null
    }
    [void] deleteWhere_2($key, $value) {
        ([AbSqlBean]$this).deleteWhere_2($key, $value)
    }
}


