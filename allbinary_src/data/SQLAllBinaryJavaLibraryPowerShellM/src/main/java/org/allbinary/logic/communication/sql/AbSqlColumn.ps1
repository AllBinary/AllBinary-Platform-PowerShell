# Generated Code Do Not Modify
# package org.allbinary.logic.communication.sql

class AbSqlColumn : AbSqlTable {
    [object] $logUtil = $null
    [object] $LARGEST_INT_VALUE_IN_COLUMN = $null
    [object] $METHOD_GET_LARGETS_INTEGER_IN_COLUMN = $null
    [object] $METHOD_GET_COLUMN = $null
    [object] $METHOD_GET_COLUMN_WHERE = $null
    [object] $INVALID_RESULT = $null

    [void] initFields_AbSqlColumn() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.LARGEST_INT_VALUE_IN_COLUMN = "`nLargest Int Value in column: "
        $this.METHOD_GET_LARGETS_INTEGER_IN_COLUMN = 'getLargestIntegerInColumn'
        $this.METHOD_GET_COLUMN = 'getColumn'
        $this.METHOD_GET_COLUMN_WHERE = 'getColumnWhere'
        $this.INVALID_RESULT = '-1'
    }
    [object] jinit_AbSqlColumn_1($databaseConnectionInfoInterface_l) {
        $this.jinit_AbSqlTable_1($databaseConnectionInfoInterface_l)
        $this.initFields_AbSqlColumn()
        return $this
    }
    [object] getLargestIntegerInColumnWhere_3($columnName, $key, $value) {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($this.sqlStrings.SELECT)
        $stringBuffer.append_1($columnName)
        $stringBuffer.append_1($this.sqlStrings.FROM)
        $stringBuffer.append_1($this.getTableName_0())
        $stringBuffer.append_1($this.sqlStrings.WHERE)
        $stringBuffer.append_1($key)
        $stringBuffer.append_1($this.sqlStrings.EQUAL_QUOTE)
        $stringBuffer.append_1($value)
        $stringBuffer.append_1($this.sqlStrings.CLOSE_QUOTE)
        $sqlStatement = $stringBuffer.toString_0()
        try {
            $largest = 0
            $rset = $this.executeSQLStatement_1($sqlStatement)
            while ($rset.next_0()) {
                $intValue = $rset.getInt_1($columnName)
                if (($intValue -gt $largest)) {
                    $largest = $intValue
                }
            }
            $largestAsString = $largest.toString_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $stringBuffer.delete_2(0, $stringBuffer.length_0())
                $stringBuffer.append_1($this.sqlStrings.SQL_STATEMENT_LABEL)
                $stringBuffer.append_1($sqlStatement)
                $stringBuffer.append_1($this.LARGEST_INT_VALUE_IN_COLUMN)
                $stringBuffer.append_1($largestAsString)
                $this.logUtil.putF_3($stringBuffer.toString_0(), $this, $this.METHOD_GET_LARGETS_INTEGER_IN_COLUMN)
            }
            return $largestAsString
        } catch {
            $jcaughtN71781 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71781, [Exception])) {
                $e = $jcaughtN71781
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGINGERROR)) {
                $this.logUtil.put_4(([JR]::str($this.FAILED_SQL_STATEMENT) + $sqlStatement), $this, $this.METHOD_GET_LARGETS_INTEGER_IN_COLUMN, $e)
            }
            return $this.INVALID_RESULT
            } else {
                throw $jcaughtN71781
            }
        }
        return $null
    }
    [object] getColumn_1($columnName) {
        $column = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($this.sqlStrings.SELECT)
        $stringBuffer.append_1($columnName)
        $stringBuffer.append_1($this.sqlStrings.FROM)
        $stringBuffer.append_1($this.getTableName_0())
        $sqlStatement = $stringBuffer.toString_0()
        try {
            $rset = $this.executeSQLStatement_1($sqlStatement)
            while ($rset.next_0()) {
                $field = $rset.getObject_1($columnName).toString_0()
                $column.add_1($field)
            }
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $stringBuffer.delete_2(0, $stringBuffer.length_0())
                $stringBuffer.append_1($this.sqlStrings.SQL_STATEMENT_LABEL)
                $stringBuffer.append_1($sqlStatement)
                $stringBuffer.append_1($this.sqlStrings.COLUMN_VALUE)
                $stringBuffer.append_1($column.toString_0())
                $this.logUtil.putF_3($stringBuffer.toString_0(), $this, $this.METHOD_GET_COLUMN)
            }
            return $column
        } catch {
            $jcaughtN72948 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72948, [Exception])) {
                $e = $jcaughtN72948
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGINGERROR)) {
                $this.logUtil.put_4(([JR]::str($this.FAILED_SQL_STATEMENT) + $sqlStatement), $this, $this.METHOD_GET_COLUMN, $e)
            }
            return $column
            } else {
                throw $jcaughtN72948
            }
        }
        return $null
    }
    [object] getColumnWhere_3($columnName, $key, $value) {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($this.sqlStrings.SELECT)
        $stringBuffer.append_1($columnName)
        $stringBuffer.append_1($this.sqlStrings.FROM)
        $stringBuffer.append_1($this.getTableName_0())
        $stringBuffer.append_1($this.sqlStrings.WHERE)
        $stringBuffer.append_1($key)
        $stringBuffer.append_1($this.sqlStrings.EQUAL_QUOTE)
        $stringBuffer.append_1($value)
        $stringBuffer.append_1($this.sqlStrings.CLOSE_QUOTE)
        $sqlStatement = $stringBuffer.toString_0()
        $column = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $rset = $null
        $field = $null
        try {
            $rset = $this.executeSQLStatement_1($sqlStatement)
            while ($rset.next_0()) {
                $field = $rset.getObject_1($columnName).toString_0()
                $column.add_1($field)
            }
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $stringBuffer.delete_2(0, $stringBuffer.length_0())
                $stringBuffer.append_1($this.sqlStrings.SQL_STATEMENT_LABEL)
                $stringBuffer.append_1($sqlStatement)
                $stringBuffer.append_1($this.sqlStrings.COLUMN_VALUE)
                $stringBuffer.append_1($column.toString_0())
                $this.logUtil.putF_3($stringBuffer.toString_0(), $this, $this.METHOD_GET_COLUMN_WHERE)
            }
            return $column
        } catch {
            $jcaughtN74216 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN74216, [Exception])) {
                $e = $jcaughtN74216
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGINGERROR)) {
                $this.logUtil.put_4(([JR]::str($this.FAILED_SQL_STATEMENT) + $sqlStatement), $this, $this.METHOD_GET_COLUMN_WHERE, $e)
            }
            return $column
            } else {
                throw $jcaughtN74216
            }
        }
        return $null
    }
}


