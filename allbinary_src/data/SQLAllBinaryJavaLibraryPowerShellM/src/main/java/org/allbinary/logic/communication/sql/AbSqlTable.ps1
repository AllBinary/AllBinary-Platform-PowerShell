# Generated Code Do Not Modify
# package org.allbinary.logic.communication.sql

class AbSqlTable : AbSqlBasic {
    [object] $logUtil = $null
    [object] $tableName = $null
    [object] $METHOD_CREATED_TABLE = $null
    [object] $METHOD_DROP_TABLE = $null
    [object] $TABLE_CREATION_SUCCESS = $null
    [object] $DROPPED_SUCCESS = $null

    [void] initFields_AbSqlTable() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.METHOD_CREATED_TABLE = 'createTable()'
        $this.METHOD_DROP_TABLE = 'dropTable()'
        $this.TABLE_CREATION_SUCCESS = 'Table Creation Successful: '
        $this.DROPPED_SUCCESS = ' Dropped Successfully'
    }
    [object] jinit_AbSqlTable_1($databaseConnectionInfoInterface_l) {
        $this.jinit_AbSqlBasic_1($databaseConnectionInfoInterface_l)
        $this.initFields_AbSqlTable()
        return $this
    }
    [void] setTableName_1($tableName_l) {
        $this.tableName = $tableName_l
    }
    [object] getTableName_0() {
        return $this.tableName
        return $null
    }
    [object] createTable_1($data) {
        try {
            $this.executeSQLStatement_1($data)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.putF_3(((($this.TABLE_CREATION_SUCCESS + $this.tableName) + ' with statement: ') + $data), $this, $this.METHOD_CREATED_TABLE)
            }
            return ($this.tableName + $this.sqlStrings.CREATE_RETURN)
        } catch {
            $jcaughtN70947 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70947, [Exception])) {
                $e = $jcaughtN70947
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGINGERROR)) {
                $this.logUtil.put_4(((('Table Creation Failed: ' + $this.tableName) + ' with statement: ') + $data), $this, $this.METHOD_CREATED_TABLE, $e)
            }
            return (('Failed to Create ' + $this.tableName) + ' table.')
            } else {
                throw $jcaughtN70947
            }
        }
        return $null
    }
    [object] dropTable_0() {
        $sqlStatement = ($this.sqlStrings.DROP_TABLE + $this.tableName)
        try {
            $this.executeSQLStatement_1($sqlStatement)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.putF_3(([JR]::str($this.SUCCESS_SQL_STATEMENT) + $sqlStatement), $this, $this.METHOD_DROP_TABLE)
            }
            return ($this.tableName + $this.DROPPED_SUCCESS)
        } catch {
            $jcaughtN71506 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71506, [Exception])) {
                $e = $jcaughtN71506
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGINGERROR)) {
                $this.logUtil.put_4(([JR]::str($this.FAILED_SQL_STATEMENT) + $sqlStatement), $this, $this.METHOD_DROP_TABLE, $e)
            }
            return (('Failed to Drop ' + $this.tableName) + ' table.')
            } else {
                throw $jcaughtN71506
            }
        }
        return $null
    }
}


