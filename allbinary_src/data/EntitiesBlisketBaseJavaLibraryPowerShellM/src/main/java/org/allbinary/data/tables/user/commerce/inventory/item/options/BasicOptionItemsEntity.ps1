# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.commerce.inventory.item.options

class BasicOptionItemsEntity : AbSqlBean {
    static [string] $jinterfaces = ' BasicOptionItemsEntityInterface '
    [object] $logUtil = $null
    [object] $basicItemData = $null
    [object] $tableName = $null

    [void] initFields_BasicOptionItemsEntity() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.basicItemData = [BasicItemData]::getInstance_0()
        $this.tableName = 'basicoptionitems'
    }
    [object] jinit_BasicOptionItemsEntity_0() {
        $this.jinit_AbSqlBean_1([InventoryDbInitInfo]::new().jinit_InventoryDbInitInfo_0())
        $this.initFields_BasicOptionItemsEntity()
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
            $jcaughtN72235 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72235, [Exception])) {
                $e = $jcaughtN72235
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, $this.INSERT, $e)
            }
            } else {
                throw $jcaughtN72235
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
            $jcaughtN72592 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72592, [Exception])) {
                $e = $jcaughtN72592
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, $this.commonStrings.delete, $e)
            }
            } else {
                throw $jcaughtN72592
            }
        }
    }
    [object] createTableStatement_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($this.sqlStrings.CREATE_TABLE).append_1($this.tableName).append_1($this.sqlStrings.START).append_1($this.basicItemData.ID).append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        $stringBuffer.append_1([BasicOptionItemData]::OPTION_ONE_TITLE).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1([BasicOptionItemData]::DEFAULT_OPTION_ITEM).append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1([BasicOptionItemData]::DEFAULT_OPTION_VALUE).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1([BasicOptionItemData]::OPTION_ONE_ONE_ITEM).append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1([BasicOptionItemData]::OPTION_ONE_ONE_VALUE).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1([BasicOptionItemData]::OPTION_ONE_TWO_ITEM).append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1([BasicOptionItemData]::OPTION_ONE_TWO_VALUE).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1([BasicOptionItemData]::OPTION_ONE_THREE_ITEM).append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1([BasicOptionItemData]::OPTION_ONE_THREE_VALUE).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1([BasicOptionItemData]::OPTION_ONE_FOUR_ITEM).append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1([BasicOptionItemData]::OPTION_ONE_FOUR_VALUE).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1([BasicOptionItemData]::OPTION_ONE_FIVE_ITEM).append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1([BasicOptionItemData]::OPTION_ONE_FIVE_VALUE).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1([BasicOptionItemData]::OPTION_ONE_SIX_ITEM).append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1([BasicOptionItemData]::OPTION_ONE_SIX_VALUE).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1([BasicOptionItemData]::OPTION_ONE_SEVEN_ITEM).append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1([BasicOptionItemData]::OPTION_ONE_SEVEN_VALUE).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1([BasicOptionItemData]::OPTION_ONE_EIGHT_ITEM).append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1([BasicOptionItemData]::OPTION_ONE_EIGHT_VALUE).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1([BasicOptionItemData]::OPTION_ONE_NINE_ITEM).append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1([BasicOptionItemData]::OPTION_ONE_NINE_VALUE).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1([EntryData]::getInstance_0().TIMECREATED).append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1([EntryData]::getInstance_0().LASTMODIFIED).append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1($this.sqlStrings.PRIMARY_KEY).append_1($this.basicItemData.ID).append_1($this.sqlStrings.END)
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


