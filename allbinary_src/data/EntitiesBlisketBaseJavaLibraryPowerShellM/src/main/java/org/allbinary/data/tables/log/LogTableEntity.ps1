# Generated Code Do Not Modify
# package org.allbinary.data.tables.log

class LogTableEntity : AbSqlBean {
    static [string] $jinterfaces = ' LogTableEntityInterface '
    [object] $tableName = $null

    [void] initFields_LogTableEntity() {
        $this.tableName = 'log'
    }
    [object] jinit_LogTableEntity_0() {
        $this.jinit_AbSqlBean_1([LogDbInitInfo]::new().jinit_LogDbInitInfo_0())
        $this.initFields_LogTableEntity()
        $this.setTableName_1($this.tableName)
        return $this
    }
    [object] createTableStatement_0() {
        $abeHttpRequestInfoData = [AbeHttpRequestInfoData]::getInstance_0()
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($this.sqlStrings.CREATE_TABLE).append_1($this.tableName).append_1($this.sqlStrings.START).append_1($this.sqlStrings.ID).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1($abeHttpRequestInfoData.HTTP_USER_AGENT).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1($abeHttpRequestInfoData.REMOTE_HOST).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN).append_1($abeHttpRequestInfoData.REMOTE_ADDRESS).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1($abeHttpRequestInfoData.REQUEST_FILE_PATH).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1($abeHttpRequestInfoData.REMOTE_PORT).append_1($this.sqlTypeStrings.MAX_INT_UNSIGNED_NOT_NULL).append_1([EntryData]::getInstance_0().TIMECREATED).append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1($this.sqlStrings.PRIMARY_KEY).append_1($this.sqlStrings.ID).append_1($this.sqlStrings.END)
        return $stringBuffer.toString_0()
        return $null
    }
    [object] createTable_0() {
        return ([AbSqlBean]$this).createTable_1($this.createTableStatement_0())
        return $null
    }
    [void] deleteWhere_2($key, $value) {
        ([AbSqlBean]$this).deleteWhere_2($key, $value)
    }
    [void] insert_1($values) {
        ([AbSqlBean]$this).insert_1($values)
    }
    [object] dropTable_0() {
        return ([AbSqlBean]$this).dropTable_0()
        return $null
    }
}


