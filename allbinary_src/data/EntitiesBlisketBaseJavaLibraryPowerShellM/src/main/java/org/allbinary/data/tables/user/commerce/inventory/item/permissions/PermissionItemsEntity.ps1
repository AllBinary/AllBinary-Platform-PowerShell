# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.commerce.inventory.item.permissions

class PermissionItemsEntity : AbSqlBean {
    static [string] $jinterfaces = ' PermissionItemsEntityInterface '
    [object] $logUtil = $null
    [object] $basicItemData = $null
    [object] $tableName = $null

    [void] initFields_PermissionItemsEntity() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.basicItemData = [BasicItemData]::getInstance_0()
        $this.tableName = 'permissionitems'
    }
    [object] jinit_PermissionItemsEntity_0() {
        $this.jinit_AbSqlBean_1([InventoryDbInitInfo]::new().jinit_InventoryDbInitInfo_0())
        $this.initFields_PermissionItemsEntity()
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
            $jcaughtN72160 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72160, [Exception])) {
                $e = $jcaughtN72160
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, $this.INSERT, $e)
            }
            } else {
                throw $jcaughtN72160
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
            $jcaughtN72517 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72517, [Exception])) {
                $e = $jcaughtN72517
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, $this.commonStrings.delete, $e)
            }
            } else {
                throw $jcaughtN72517
            }
        }
    }
    [object] createTableStatement_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($this.sqlStrings.CREATE_TABLE).append_1($this.tableName).append_1($this.sqlStrings.START).append_1($this.basicItemData.ID).append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1($this.basicItemData.NUMBER).append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1([EntryData]::getInstance_0().ENABLE).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1([PermissionItemData]::WHO).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1([PermissionItemData]::WHAT).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1([PermissionItemData]::TYPE).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1([PermissionItemData]::REMOTE_ADDR).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1([PermissionItemData]::START_TIME).append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1([PermissionItemData]::END_TIME).append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1($this.basicItemData.PRICE).append_1(' DECIMAL (11,2) NOT NULL,').append_1([EntryData]::getInstance_0().TIMECREATED).append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1([EntryData]::getInstance_0().LASTMODIFIED).append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1($this.sqlStrings.PRIMARY_KEY).append_1($this.basicItemData.ID).append_1($this.sqlStrings.END)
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


