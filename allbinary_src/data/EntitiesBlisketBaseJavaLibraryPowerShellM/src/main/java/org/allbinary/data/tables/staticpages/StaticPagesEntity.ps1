# Generated Code Do Not Modify
# package org.allbinary.data.tables.staticpages

class StaticPagesEntity : AbSqlBean {
    static [string] $jinterfaces = ' StaticPagesEntityInterface '
    [object] $logUtil = $null
    [object] $basicItemData = $null
    [object] $TABLENAME = $null

    [void] initFields_StaticPagesEntity() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.basicItemData = [BasicItemData]::getInstance_0()
        $this.TABLENAME = 'staticpages'
    }
    [object] jinit_StaticPagesEntity_0() {
        $this.jinit_AbSqlBean_1([StaticPagesDbInitInfo]::new().jinit_StaticPagesDbInitInfo_0())
        $this.initFields_StaticPagesEntity()
        $this.setTableName_1($this.TABLENAME)
        return $this
    }
    [void] insert_1($values) {
        try {
            ([AbSqlBean]$this).insert_1($values)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.putF_3($this.commonStrings.SUCCESS, $this, $this.INSERT)
            }
        } catch {
            $jcaughtN73278 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN73278, [Exception])) {
                $e = $jcaughtN73278
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, $this.INSERT, $e)
            }
            } else {
                throw $jcaughtN73278
            }
        }
    }
    [object] getFile_2($store, $keywords) {
        $whereHashMap = [StdUtil]::getInstance_0().createHashMap_0()
        $whereHashMap.put_2([StoreFrontData]::getInstance_0().NAME, $store)
        $whereHashMap.put_2($this.basicItemData.KEYWORDS, $keywords)
        $file = ([AbSqlBean]$this).getField_2($whereHashMap, [SearchData]::PAGE)
        return $file
        return $null
    }
    [void] delete_1($keywords) {
        ([AbSqlBean]$this).deleteWhere_2($this.basicItemData.KEYWORDS, $keywords)
    }
    [object] dropTable_0() {
        $returnStr = ([AbSqlBean]$this).dropTable_0()
        return $returnStr
        return $null
    }
    [void] update_1($updatedValues) {
        ([AbSqlBean]$this).updateWhere_3($this.basicItemData.KEYWORDS, $updatedValues.get_1($this.basicItemData.KEYWORDS), $updatedValues)
    }
    [object] createTableStatement_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($this.sqlStrings.CREATE_TABLE).append_1($this.TABLENAME).append_1($this.sqlStrings.START).append_1([StoreFrontData]::getInstance_0().NAME).append_1($this.sqlTypeStrings.SIXTY_CHAR_COLUMN_NOT_NULL).append_1($this.basicItemData.KEYWORDS).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1([SearchData]::PAGE).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1($this.sqlStrings.PRIMARY_KEY).append_1([StoreFrontData]::getInstance_0().NAME).append_1([CommonSeps]::getInstance_0().COMMA_SEP).append_1($this.basicItemData.KEYWORDS).append_1($this.sqlStrings.END)
        return $stringBuffer.toString_0()
        return $null
    }
    [object] createTable_0() {
        return ([AbSqlBean]$this).createTable_1($this.createTableStatement_0())
        return $null
    }
}


