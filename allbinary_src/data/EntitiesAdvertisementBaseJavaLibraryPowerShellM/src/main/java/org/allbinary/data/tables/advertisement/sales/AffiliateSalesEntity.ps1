# Generated Code Do Not Modify
# package org.allbinary.data.tables.advertisement.sales

class AffiliateSalesEntity : AbSqlBean {
    static [string] $jinterfaces = ' AffiliateSalesEntityInterface '
    [object] $logUtil = $null
    [object] $tableName = $null

    [void] initFields_AffiliateSalesEntity() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.tableName = 'affiliate'
    }
    [object] jinit_AffiliateSalesEntity_0() {
        $this.jinit_AbSqlBean_1([UserDbInitInfo]::new().jinit_UserDbInitInfo_0())
        $this.initFields_AffiliateSalesEntity()
        $this.setTableName_1($this.tableName)
        return $this
    }
    [void] delete_1($value) {
        try {
            ([AbSqlBean]$this).deleteWhere_2([StoreFrontData]::getInstance_0().NAME, $value)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.putF_3($this.commonStrings.SUCCESS, $this, $this.commonStrings.delete)
            }
        } catch {
            $jcaughtN72067 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72067, [Exception])) {
                $e = $jcaughtN72067
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, $this.commonStrings.delete, $e)
            }
            } else {
                throw $jcaughtN72067
            }
        }
    }
    [object] createTableStatement_0() {
        $entryData = [EntryData]::getInstance_0()
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($this.sqlStrings.CREATE_TABLE)
        $stringBuffer.append_1($this.getTableName_0())
        $stringBuffer.append_1($this.sqlStrings.START)
        $stringBuffer.append_1($entryData.ID).append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1([StoreFrontData]::getInstance_0().NAME).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1([GroupData]::NAME).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1([DynamicObjectData]::NAME).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1($entryData.TIMECREATED).append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1($entryData.LASTMODIFIED).append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1($this.sqlStrings.PRIMARY_KEY).append_1($entryData.ID).append_1($this.sqlStrings.END)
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


