# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.commerce.inventory.item.groups

class BasicGroupItemsEntity : AbSqlBean {
    static [string] $jinterfaces = ' BasicGroupItemsEntityInterface '
    [object] $logUtil = $null
    [object] $basicItemData = $null
    [object] $tableName = $null

    [void] initFields_BasicGroupItemsEntity() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.basicItemData = [BasicItemData]::getInstance_0()
        $this.tableName = 'basicgroupeditems'
    }
    [object] jinit_BasicGroupItemsEntity_0() {
        $this.jinit_AbSqlBean_1([InventoryDbInitInfo]::new().jinit_InventoryDbInitInfo_0())
        $this.initFields_BasicGroupItemsEntity()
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
            $jcaughtN72180 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72180, [Exception])) {
                $e = $jcaughtN72180
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, $this.INSERT, $e)
            }
            } else {
                throw $jcaughtN72180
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
            $jcaughtN72537 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72537, [Exception])) {
                $e = $jcaughtN72537
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, $this.commonStrings.delete, $e)
            }
            } else {
                throw $jcaughtN72537
            }
        }
    }
    [object] createTableStatement_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($this.sqlStrings.CREATE_TABLE).append_1($this.tableName).append_1($this.sqlStrings.START).append_1($this.basicItemData.ID).append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1([BasicGroupItemData]::ITEM_ONE).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1([BasicGroupItemData]::ITEM_TWO).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1([BasicGroupItemData]::ITEM_THREE).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1([BasicGroupItemData]::ITEM_FOUR).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1([BasicGroupItemData]::ITEM_FIVE).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1([BasicGroupItemData]::ITEM_SIX).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1([BasicGroupItemData]::ITEM_SEVEN).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1([BasicGroupItemData]::ITEM_EIGHT).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1([BasicGroupItemData]::ITEM_NINE).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1([BasicGroupItemData]::ITEM_TEN).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1([EntryData]::getInstance_0().TIMECREATED).append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1([EntryData]::getInstance_0().LASTMODIFIED).append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1($this.sqlStrings.PRIMARY_KEY).append_1($this.basicItemData.ID).append_1($this.sqlStrings.END)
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
}


