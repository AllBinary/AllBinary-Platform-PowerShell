# Generated Code Do Not Modify
# package org.allbinary.logic.communication.sql

class AbSqlTableUtil : JObject {
    [object] $TABLE_LABEL = $null
    [object] $stringUtil = $null
    [object] $commonStrings = $null
    [object] $commonSeps = $null
    [object] $sqlStrings = $null
    static [object] $instance = $null

    static AbSqlTableUtil() {
        [AbSqlTableUtil]::instance = [AbSqlTableUtil]::new().jinit_AbSqlTableUtil_0()
    }

    [void] initFields_AbSqlTableUtil() {
        $this.TABLE_LABEL = 'Table: '
        $this.stringUtil = [StringUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.commonSeps = [CommonSeps]::getInstance_0()
        $this.sqlStrings = [SqlStrings]::getInstance_0()
    }

    [object] jinit_AbSqlTableUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_AbSqlTableUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [AbSqlTableUtil]::instance
        return $null
    }
    [object] backupTable_1($abSqlTable) {
        $tableName = $abSqlTable.getTableName_0()
        return (($this.TABLE_LABEL + $tableName) + ' Backup Failed')
        return $null
    }
    [object] restoreTable_2($abSqlTable, $portion) {
        $tableName = $abSqlTable.getTableName_0()
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($this.TABLE_LABEL)
        $stringBuffer.append_1($tableName)
        $stringBuffer.append_1(' Restoration Failed')
        return $stringBuffer.toString_0()
        return $null
    }
}


