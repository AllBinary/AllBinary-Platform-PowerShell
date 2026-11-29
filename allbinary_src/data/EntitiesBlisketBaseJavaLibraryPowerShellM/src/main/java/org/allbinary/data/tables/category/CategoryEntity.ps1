# Generated Code Do Not Modify
# package org.allbinary.data.tables.category

class CategoryEntity : AbSqlBean {
    static [string] $jinterfaces = ' CategoryEntityInterface '
    [object] $logUtil = $null
    [object] $tableName = $null

    [void] initFields_CategoryEntity() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.tableName = 'categories'
    }
    [object] jinit_CategoryEntity_1($categoryFactoryInterface) {
        $this.jinit_AbSqlBean_1([InventoryDbInitInfo]::new().jinit_InventoryDbInitInfo_0())
        $this.initFields_CategoryEntity()
        $this.setTableName_1($this.tableName)
        return $this
    }
    [object] jinit_CategoryEntity_0() {
        $this.jinit_AbSqlBean_1([InventoryDbInitInfo]::new().jinit_InventoryDbInitInfo_0())
        $this.initFields_CategoryEntity()
        $this.setTableName_1($this.tableName)
        return $this
    }
    [void] insert_1([object]$category) {
        try {
            $categoryVector = $category.toVector_0()
            $values = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
            $values.add_1($categoryVector.get_1(0))
            $values.add_1($categoryVector.get_1(1))
            ([AbSqlBean]$this).insert_1($values)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.putF_3($this.commonStrings.SUCCESS, $this, $this.INSERT)
            }
        } catch {
            $jcaughtN73981 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN73981, [Exception])) {
                $e = $jcaughtN73981
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, $this.INSERT, $e)
            }
            } else {
                throw $jcaughtN73981
            }
        }
    }
    [void] delete_1($value) {
        try {
            ([AbSqlBean]$this).deleteWhere_2([CategoryData]::getInstance_0().NAME, $value)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.putF_3($this.commonStrings.SUCCESS, $this, $this.commonStrings.delete)
            }
        } catch {
            $jcaughtN74516 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN74516, [Exception])) {
                $e = $jcaughtN74516
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, $this.commonStrings.delete, $e)
            }
            } else {
                throw $jcaughtN74516
            }
        }
    }
    [object] createTableStatement_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($this.sqlStrings.CREATE_TABLE)
        $stringBuffer.append_1($this.tableName)
        $stringBuffer.append_1($this.sqlStrings.START)
        $stringBuffer.append_1([CategoryData]::getInstance_0().NAME)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1([CategoryData]::getInstance_0().LEVEL)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        $stringBuffer.append_1($this.sqlStrings.PRIMARY_KEY)
        $stringBuffer.append_1([CategoryData]::getInstance_0().NAME)
        $stringBuffer.append_1($this.sqlStrings.END)
        return $stringBuffer.toString_0()
        return $null
    }
    [object] createTable_0() {
        return ([AbSqlBean]$this).createTable_1($this.createTableStatement_0())
        return $null
    }
    [void] update_1($updatedValues) {
        ([AbSqlBean]$this).updateWhere_3([CategoryData]::getInstance_0().NAME, $updatedValues.get_1([CategoryData]::getInstance_0().NAME), $updatedValues)
    }
    [object] dropTable_0() {
        return ([AbSqlBean]$this).dropTable_0()
        return $null
    }
    [void] insert_1([object]$values) {
        ([AbSqlBean]$this).insert_1($values)
    }
}


