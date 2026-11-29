# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.quoterequest

class QuoteRequestEntity : AbSqlBean {
    static [string] $jinterfaces = ' QuoteRequestEntityInterface '
    [object] $logUtil = $null
    [object] $tableName = $null

    [void] initFields_QuoteRequestEntity() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.tableName = 'quoterequest'
    }
    [object] jinit_QuoteRequestEntity_0() {
        $this.jinit_AbSqlBean_1([UserDbInitInfo]::new().jinit_UserDbInitInfo_0())
        $this.initFields_QuoteRequestEntity()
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
            $jcaughtN73353 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN73353, [Exception])) {
                $e = $jcaughtN73353
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, $this.INSERT, $e)
            }
            } else {
                throw $jcaughtN73353
            }
        }
    }
    [object] get_2($userName, $id) {
        $row = [StdUtil]::getInstance_0().createHashMap_0()
        $row.put_2([UserData]::USERNAME, $userName)
        $row.put_2([QuoteRequestData]::getInstance_0().ID, [JInteger]::toString_1($id))
        $quoteRequestHashMap = ([AbSqlBean]$this).getRow_1($row)
        if ((-not [JR]::isNull($quoteRequestHashMap))) {
            return [QuoteRequest]::new().jinit_QuoteRequest_1($quoteRequestHashMap)
        } else {
            return $null
        }
        return $null
    }
    [object] getIds_1($userName) {
        return ([AbSqlBean]$this).getColumnWhere_3([QuoteRequestData]::getInstance_0().ID, [UserData]::USERNAME, $userName)
        return $null
    }
    [void] deleteWhere_2($key, $value) {
        try {
            ([AbSqlBean]$this).deleteWhere_2($key, $value)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.putF_3($this.commonStrings.SUCCESS, $this, 'deleteWhere')
            }
        } catch {
            $jcaughtN74189 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN74189, [Exception])) {
                $e = $jcaughtN74189
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, 'deleteWhere', $e)
            }
            } else {
                throw $jcaughtN74189
            }
        }
    }
    [object] createTableStatement_0() {
        $quoteRequestData = [QuoteRequestData]::getInstance_0()
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($this.sqlStrings.CREATE_TABLE).append_1($this.tableName).append_1($this.sqlStrings.START)
        $stringBuffer.append_1($quoteRequestData.ID).append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        $stringBuffer.append_1([UserData]::USERNAME)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1($quoteRequestData.PROJECT_INFO)
        $stringBuffer.append_1($this.sqlTypeStrings.BLOB_NOT_NULL)
        $stringBuffer.append_1($quoteRequestData.CUSTOMER_COMMENTS)
        $stringBuffer.append_1($this.sqlTypeStrings.BLOB_NOT_NULL)
        $stringBuffer.append_1($quoteRequestData.BUDGET)
        $stringBuffer.append_1($this.sqlTypeStrings.BLOB_NOT_NULL)
        $stringBuffer.append_1($quoteRequestData.TIMEFRAME)
        $stringBuffer.append_1($this.sqlTypeStrings.BLOB_NOT_NULL)
        $stringBuffer.append_1($quoteRequestData.COMMENTS)
        $stringBuffer.append_1($this.sqlTypeStrings.BLOB_NOT_NULL)
        $stringBuffer.append_1([EntryData]::getInstance_0().TIMECREATED)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        $stringBuffer.append_1([EntryData]::getInstance_0().LASTMODIFIED)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        $stringBuffer.append_1($this.sqlStrings.PRIMARY_KEY)
        $stringBuffer.append_1($quoteRequestData.ID)
        $stringBuffer.append_1($this.sqlStrings.END)
        return $stringBuffer.toString_0()
        return $null
    }
    [object] createTable_0() {
        return ([AbSqlBean]$this).createTable_1($this.createTableStatement_0())
        return $null
    }
    [object] dropTable_0() {
        $result = [JString]::newString_1(([AbSqlBean]$this).dropTable_0())
        return $result
        return $null
    }
    [void] update_2($userName, $updatedValues) {
        ([AbSqlBean]$this).updateWhere_3([UserData]::USERNAME, $userName, $updatedValues)
    }
}


