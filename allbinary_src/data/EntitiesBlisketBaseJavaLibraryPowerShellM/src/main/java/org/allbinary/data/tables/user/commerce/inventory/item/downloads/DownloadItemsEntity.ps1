# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.commerce.inventory.item.downloads

class DownloadItemsEntity : AbSqlBean {
    static [string] $jinterfaces = ' DownloadItemsEntityInterface '
    [object] $logUtil = $null
    [object] $basicItemData = $null
    [object] $tableName = $null

    [void] initFields_DownloadItemsEntity() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.basicItemData = [BasicItemData]::getInstance_0()
        $this.tableName = 'downloaditems'
    }
    [object] jinit_DownloadItemsEntity_0() {
        $this.jinit_AbSqlBean_1([InventoryDbInitInfo]::new().jinit_InventoryDbInitInfo_0())
        $this.initFields_DownloadItemsEntity()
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
            $jcaughtN73487 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN73487, [Exception])) {
                $e = $jcaughtN73487
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, $this.INSERT, $e)
            }
            } else {
                throw $jcaughtN73487
            }
        }
    }
    [void] delete_1($value) {
        try {
            ([AbSqlBean]$this).deleteWhere_2([DownloadItemData]::ID, $value)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.putF_3($this.commonStrings.SUCCESS, $this, $this.commonStrings.delete)
            }
        } catch {
            $jcaughtN73844 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN73844, [Exception])) {
                $e = $jcaughtN73844
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, $this.commonStrings.delete, $e)
            }
            } else {
                throw $jcaughtN73844
            }
        }
    }
    [void] update_1($updatedValues) {
        ([AbSqlBean]$this).updateWhere_3([DownloadItemData]::ID, $updatedValues.get_1([DownloadItemData]::ID), $updatedValues)
    }
    [object] getForItem_1($id) {
        $returnVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $keysAndValues = [StdUtil]::getInstance_0().createHashMap_0()
        $keysAndValues.put_2($this.basicItemData.ID, $id)
        $vector = ([AbSqlBean]$this).getRows_1($keysAndValues)
        $size = $vector.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $hashMap = $vector.get_1($index)
            $returnVector.add_1([DownloadableItem]::new().jinit_DownloadableItem_1($hashMap))
        }
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
            $this.logUtil.putF_3(('Found: ' + [JR]::str($size)), $this, 'getForItem')
        }
        return $returnVector
        return $null
    }
    [object] getForItem_2($id, $downloadItemId) {
        $returnVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $keysAndValues = [StdUtil]::getInstance_0().createHashMap_0()
        $keysAndValues.put_2($this.basicItemData.ID, $id)
        $keysAndValues.put_2([DownloadItemData]::ID, $downloadItemId)
        $vector = ([AbSqlBean]$this).getRows_1($keysAndValues)
        $size = $vector.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $hashMap = $vector.get_1($index)
            $returnVector.add_1([DownloadableItem]::new().jinit_DownloadableItem_1($hashMap))
        }
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
            $this.logUtil.putF_3(('Found: ' + [JR]::str($size)), $this, 'getForItem')
        }
        return $returnVector
        return $null
    }
    [object] createTableStatement_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($this.sqlStrings.CREATE_TABLE).append_1($this.tableName).append_1($this.sqlStrings.START).append_1([DownloadItemData]::ID).append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1($this.basicItemData.ID).append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1([EntryData]::getInstance_0().ENABLE).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1([DownloadItemData]::SPECIAL_NAME).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1([DownloadItemData]::VERSION).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1([DownloadItemData]::CHANGES).append_1($this.sqlTypeStrings.BLOB_NOT_NULL).append_1([DownloadItemData]::SYSTEM).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1([DownloadItemData]::PLATFORM).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1([DownloadItemData]::LICENSE_FILE).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1([DownloadItemData]::FILE).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1([DownloadItemData]::SIZE).append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1([DownloadItemData]::VALID_TIME).append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1([DownloadItemData]::RETRIES).append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1([EntryData]::getInstance_0().TIMECREATED).append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1([EntryData]::getInstance_0().LASTMODIFIED).append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1($this.sqlStrings.PRIMARY_KEY).append_1([DownloadItemData]::ID).append_1($this.sqlStrings.END)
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
}


