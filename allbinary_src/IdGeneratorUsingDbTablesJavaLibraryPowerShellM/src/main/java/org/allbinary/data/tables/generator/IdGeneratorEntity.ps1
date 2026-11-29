# Generated Code Do Not Modify
# package org.allbinary.data.tables.generator

class IdGeneratorEntity : AbSqlBean {
    static [string] $jinterfaces = ' IdGeneratorEntityInterface '
    [object] $logUtil = $null
    [object] $tableName = $null
    [object] $tableData = $null
    [object] $NAME = $null
    [object] $VALUE = $null

    [void] initFields_IdGeneratorEntity() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.tableName = 'idgenerator'
        $this.NAME = 'NAME'
        $this.VALUE = 'VALUE'
    }
    [object] jinit_IdGeneratorEntity_0() {
        $this.jinit_AbSqlBean_1([UserDbInitInfo]::new().jinit_UserDbInitInfo_0())
        $this.initFields_IdGeneratorEntity()
        $this.tableData = [StringMaker]::new().jinit_StringMaker_0().append_1($this.sqlStrings.CREATE_TABLE).append_1($this.tableName).append_1($this.sqlStrings.START).append_1($this.NAME).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1($this.VALUE).append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1($this.sqlStrings.PRIMARY_KEY).append_1($this.NAME).append_1($this.sqlStrings.END).toString_0()
        ([AbSqlBean]$this).setTableName_1($this.tableName)
        return $this
    }
    [object] get_1($name_l) {
        $keysAndValues = [StdUtil]::getInstance_0().createHashMap_0()
        $keysAndValues.put_2($this.NAME, $name_l)
        $hashMap = ([AbSqlBean]$this).getRow_1($keysAndValues)
        if ((($hashMap.get_1($this.NAME)).compareTo_1($name_l) -ne 0)) {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('results do not match'))
        }
        $value_l = $hashMap.get_1($this.VALUE)
        return [JLong]::parseLong_1($value_l)
        return $null
    }
    [void] insert_1($values) {
        try {
            ([AbSqlBean]$this).insert_1($values)
            $this.logUtil.putF_3($this.commonStrings.SUCCESS, $this, $this.INSERT)
        } catch {
            $jcaughtN72817 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72817, [Exception])) {
                $e = $jcaughtN72817
            $this.logUtil.put_4($this.commonStrings.FAILURE, $this, $this.INSERT, $e)
            } else {
                throw $jcaughtN72817
            }
        }
    }
    [void] delete_1($value_l) {
        try {
            ([AbSqlBean]$this).deleteWhere_2($this.NAME, $value_l)
            $this.logUtil.putF_3($this.commonStrings.SUCCESS, $this, $this.commonStrings.delete)
        } catch {
            $jcaughtN73054 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN73054, [Exception])) {
                $e = $jcaughtN73054
            $this.logUtil.put_4($this.commonStrings.FAILURE, $this, $this.commonStrings.delete, $e)
            } else {
                throw $jcaughtN73054
            }
        }
    }
    [void] update_2($name_l, $value_l) {
        $map = [StdUtil]::getInstance_0().createHashMap_0()
        $map.put_2($this.NAME, $name_l)
        $map.put_2($this.VALUE, $value_l.toString_0())
        $this.update_1($map)
    }
    [void] update_1($hashMap) {
        ([AbSqlBean]$this).updateWhere_3($this.NAME, $hashMap.get_1($this.NAME), $hashMap)
    }
    [object] createTable_0() {
        $returnStr = ([AbSqlBean]$this).createTable_1($this.tableData)
        return $returnStr
        return $null
    }
    [object] dropTable_0() {
        return ([AbSqlBean]$this).dropTable_0()
        return $null
    }
    [void] deleteWhere_2($key, $value_l) {
        ([AbSqlBean]$this).deleteWhere_2($key, $value_l)
    }
}


