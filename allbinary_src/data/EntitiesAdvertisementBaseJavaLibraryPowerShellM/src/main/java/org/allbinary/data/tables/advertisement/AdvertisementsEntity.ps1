# Generated Code Do Not Modify
# package org.allbinary.data.tables.advertisement

class AdvertisementsEntity : AbSqlBean {
    static [string] $jinterfaces = ' AdvertisementsEntityInterface '
    [object] $logUtil = $null
    [object] $tableName = $null
    [object] $_INDEX = $null

    [void] initFields_AdvertisementsEntity() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.tableName = 'advertisements'
        $this._INDEX = '_index'
    }
    [object] jinit_AdvertisementsEntity_0() {
        $this.jinit_AbSqlBean_1([UserDbInitInfo]::new().jinit_UserDbInitInfo_0())
        $this.initFields_AdvertisementsEntity()
        $this.setTableName_1($this.tableName)
        return $this
    }
    [void] delete_1($value) {
        try {
            ([AbSqlBean]$this).deleteWhere_2([EntryData]::getInstance_0().ID, $value)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.putF_3($this.commonStrings.SUCCESS, $this, $this.commonStrings.delete)
            }
        } catch {
            $jcaughtN73465 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN73465, [Exception])) {
                $e = $jcaughtN73465
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, $this.commonStrings.delete, $e)
            }
            } else {
                throw $jcaughtN73465
            }
        }
    }
    [object] get_1($storeName) {
        $keysAndValues = [StdUtil]::getInstance_0().createHashMap_0()
        $keysAndValues.put_2([StoreFrontData]::getInstance_0().NAME, $storeName)
        $hashMapVector = ([AbSqlBean]$this).getRows_1($keysAndValues)
        $vector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $size = $hashMapVector.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $hashMap = $hashMapVector.get_1($index)
        }
        return $vector
        return $null
    }
    [object] get_2($storeName, $advertismentName) {
        $keysAndValues = [StdUtil]::getInstance_0().createHashMap_0()
        $keysAndValues.put_2([StoreFrontData]::getInstance_0().NAME, $storeName)
        $keysAndValues.put_2([AdvertisementData]::getInstance_0().NAME, $advertismentName)
        $hashMap = ([AbSqlBean]$this).getRow_1($keysAndValues)
        return $null
        return $null
    }
    [object] createTableStatement_0() {
        $advertisementData = [AdvertisementData]::getInstance_0()
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($this.sqlStrings.CREATE_TABLE)
        $stringBuffer.append_1($this.getTableName_0()).append_1($this.sqlStrings.START).append_1($advertisementData.NAME).append_1($this._INDEX).append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1($advertisementData.NAME).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1([StoreFrontData]::getInstance_0().NAME).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1($advertisementData.DESCRIPTION).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1([DynamicObjectData]::NAME).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1([EntryData]::getInstance_0().TIMECREATED).append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1([EntryData]::getInstance_0().LASTMODIFIED).append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1($this.sqlStrings.PRIMARY_KEY).append_1($advertisementData.NAME).append_1($this.sqlStrings.END)
        return $stringBuffer.toString_0()
        return $null
    }
    [object] createTable_0() {
        $returnStr = ([AbSqlBean]$this).createTable_1($this.createTableStatement_0())
        return $returnStr
        return $null
    }
    [void] update_1($updatedValues) {
        ([AbSqlBean]$this).updateWhere_3([EntryData]::getInstance_0().ID, $updatedValues.get_1([EntryData]::getInstance_0().ID), $updatedValues)
    }
    [object] dropTable_0() {
        return ([AbSqlBean]$this).dropTable_0()
        return $null
    }
    [void] insert_1($values) {
        ([AbSqlBean]$this).insert_1($values)
    }
}


