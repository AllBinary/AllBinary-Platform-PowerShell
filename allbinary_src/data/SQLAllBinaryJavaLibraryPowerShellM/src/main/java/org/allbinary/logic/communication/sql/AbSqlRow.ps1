# Generated Code Do Not Modify
# package org.allbinary.logic.communication.sql

class AbSqlRow : AbSqlColumn {
    [object] $logUtil = $null
    [object] $EQUAL_QUOTE = $null
    [object] $ESCAPE_QUOTES = $null
    [object] $GET_ROW = $null
    [object] $METHOD_GET_ROW = $null
    [object] $METHOD_GET_ROWS = $null
    [object] $METHOD_GET_ALL_ROWS = $null
    [object] $METHOD_UPDATE_WHERE = $null
    [object] $METHOD_GET_ROWS_WHERE_BETWEEN = $null
    [object] $METHOD_DELETE_WHERE = $null
    [object] $ROW_VALUE_LABEL = $null
    [object] $ROW_VALUES_LABEL = $null
    [object] $NO_RESULTS_IN_RESULT_SET = $null
    [object] $COLUMN_NAME_LABEL = $null
    [object] $INSERT_END = $null

    [void] initFields_AbSqlRow() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.EQUAL_QUOTE = "=`""
        $this.ESCAPE_QUOTES = "\`""
        $this.GET_ROW = 'Row Value: '
        $this.METHOD_GET_ROW = 'getRow()'
        $this.METHOD_GET_ROWS = 'getRows()'
        $this.METHOD_GET_ALL_ROWS = 'getAllRows()'
        $this.METHOD_UPDATE_WHERE = 'updateWhere()'
        $this.METHOD_GET_ROWS_WHERE_BETWEEN = 'getRowsWhereBetween()'
        $this.METHOD_DELETE_WHERE = 'deleteWhere()'
        $this.ROW_VALUE_LABEL = 'Row Value: '
        $this.ROW_VALUES_LABEL = 'Row Values: '
        $this.NO_RESULTS_IN_RESULT_SET = 'No Results in ResultSet'
        $this.COLUMN_NAME_LABEL = 'columnName: '
        $this.INSERT_END = ''')'
    }
    [object] jinit_AbSqlRow_1($databaseConnectionInfoInterface_l) {
        $this.jinit_AbSqlColumn_1($databaseConnectionInfoInterface_l)
        $this.initFields_AbSqlRow()
        return $this
    }
    [object] getValue_1($value) {
        if ([StringValidationUtil]::getInstance_0().isEmpty_1($value)) {
            return $this.stringUtil.EMPTY_STRING
        } else {
            return $value
        }
        return $null
    }
    [void] updateWhere_3($key, $value, $updatedKeyValuePairs) {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($this.sqlStrings.UPDATE)
        $stringBuffer.append_1($this.getTableName_0())
        $stringBuffer.append_1($this.sqlStrings.SET)
        try {
            $keyArray = $updatedKeyValuePairs.keySet_0().toArray_0()
            $size = $keyArray.Length
            $i = 0
            for (; ($i -lt $size); $i++) {
                $columnName = $keyArray[$i].toString_0()
                $stringBuffer.append_1($this.commonSeps.SPACE)
                $stringBuffer.append_1($columnName)
                $stringBuffer.append_1($this.EQUAL_QUOTE)
                $columnValue = $updatedKeyValuePairs.get_1($columnName)
                if (([JR]::isNull($columnValue))) {
                    $columnValue = $this.stringUtil.EMPTY_STRING
                } else {
                    $columnValue = [Replace]::new().jinit_Replace_2($this.sqlStrings.CLOSE_QUOTE, $this.ESCAPE_QUOTES).all_1($columnValue)
                }
                $stringBuffer.append_1($this.getValue_1($columnValue))
                $stringBuffer.append_1($this.sqlStrings.CLOSE_QUOTE)
                if (($i -lt [JR]::i32($size - 1))) {
                    $stringBuffer.append_1($this.commonSeps.COMMA)
                }
            }
            $stringBuffer.append_1($this.sqlStrings.WHERE)
            $stringBuffer.append_1($key)
            $stringBuffer.append_1($this.sqlStrings.EQUAL_QUOTE)
            $stringBuffer.append_1($this.getValue_1($value))
            $stringBuffer.append_1($this.sqlStrings.CLOSE_QUOTE)
            $sqlStatement = $stringBuffer.toString_0()
            $this.executeSQLStatement_1($sqlStatement)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.putF_3(([JR]::str($this.SUCCESS_SQL_STATEMENT) + $sqlStatement), $this, $this.METHOD_UPDATE_WHERE)
            }
        } catch {
            $jcaughtN72570 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72570, [Exception])) {
                $e = $jcaughtN72570
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGINGERROR)) {
                $this.logUtil.put_4(($this.FAILED_SQL_STATEMENT + $stringBuffer), $this, $this.METHOD_UPDATE_WHERE, $e)
            }
            } else {
                throw $jcaughtN72570
            }
        }
    }
    [void] updateWhere_2($whereKeyValuePairs, $updatedKeyValuePairs) {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($this.sqlStrings.UPDATE)
        $stringBuffer.append_1($this.getTableName_0())
        $stringBuffer.append_1($this.sqlStrings.SET)
        try {
            $keyArray = $updatedKeyValuePairs.keySet_0().toArray_0()
            $size = $keyArray.Length
            $i = 0
            for (; ($i -lt $size); $i++) {
                $columnName = $keyArray[$i].toString_0()
                $stringBuffer.append_1($this.commonSeps.SPACE)
                $stringBuffer.append_1($columnName)
                $stringBuffer.append_1($this.EQUAL_QUOTE)
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                    $this.logUtil.putF_3(($this.COLUMN_NAME_LABEL + $columnName), $this, $this.METHOD_UPDATE_WHERE)
                }
                $columnValue = $updatedKeyValuePairs.get_1($columnName)
                if (([JR]::isNull($columnValue))) {
                    $columnValue = $this.stringUtil.EMPTY_STRING
                } else {
                    $columnValue = [Replace]::new().jinit_Replace_2($this.sqlStrings.CLOSE_QUOTE, $this.ESCAPE_QUOTES).all_1($columnValue)
                }
                $stringBuffer.append_1($this.getValue_1($columnValue))
                $stringBuffer.append_1($this.sqlStrings.CLOSE_QUOTE)
                if (($i -lt [JR]::i32($size - 1))) {
                    $stringBuffer.append_1($this.commonSeps.COMMA)
                }
            }
            $stringBuffer.append_1($this.sqlStrings.WHERE)
            $set = $whereKeyValuePairs.keySet_0()
            $keyArray2 = $set.toArray_0()
            $size2 = $keyArray2.Length
            $i = 0
            for (; ($i -lt $size2); $i++) {
                $key = $keyArray2[$i]
                $value = $whereKeyValuePairs.get_1($key)
                if ($true) {
                    $stringBuffer.append_1($key)
                    $stringBuffer.append_1($this.sqlStrings.EQUAL_QUOTE)
                    $stringBuffer.append_1($this.getValue_1($value))
                    $stringBuffer.append_1($this.sqlStrings.CLOSE_QUOTE)
                    if (($i -lt [JR]::i32($size2 - 1))) {
                        $stringBuffer.append_1($this.sqlStrings.AND)
                    }
                }
            }
            $sqlStatement = $stringBuffer.toString_0()
            $this.executeSQLStatement_1($sqlStatement)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.putF_3(([JR]::str($this.SUCCESS_SQL_STATEMENT) + $sqlStatement), $this, $this.METHOD_UPDATE_WHERE)
            }
        } catch {
            $jcaughtN74154 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN74154, [Exception])) {
                $e = $jcaughtN74154
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGINGERROR)) {
                $this.logUtil.put_4(($this.FAILED_SQL_STATEMENT + $stringBuffer), $this, $this.METHOD_UPDATE_WHERE, $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN74154
            }
        }
    }
    [void] deleteWhere_2($key, $value) {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($this.sqlStrings.DELETE)
        $stringBuffer.append_1($this.sqlStrings.FROM)
        $stringBuffer.append_1($this.getTableName_0())
        $stringBuffer.append_1($this.sqlStrings.WHERE)
        $stringBuffer.append_1($key)
        $stringBuffer.append_1($this.sqlStrings.EQUAL_QUOTE)
        $stringBuffer.append_1($value)
        $stringBuffer.append_1($this.sqlStrings.CLOSE_QUOTE)
        try {
            $sqlStatement = $stringBuffer.toString_0()
            $this.executeSQLStatement_1($sqlStatement)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.putF_3(([JR]::str($this.SUCCESS_SQL_STATEMENT) + $sqlStatement), $this, $this.METHOD_DELETE_WHERE)
            }
        } catch {
            $jcaughtN76509 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN76509, [Exception])) {
                $e = $jcaughtN76509
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGINGERROR)) {
                $this.logUtil.put_4(([JR]::str($this.FAILED_SQL_STATEMENT) + $stringBuffer.toString_0()), $this, $this.METHOD_DELETE_WHERE, $e)
            }
            } else {
                throw $jcaughtN76509
            }
        }
    }
    [void] deleteWhere_1($keysAndValues) {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($this.sqlStrings.DELETE)
        $stringBuffer.append_1($this.sqlStrings.FROM)
        $stringBuffer.append_1($this.getTableName_0())
        $stringBuffer.append_1($this.sqlStrings.WHERE)
        try {
            $set = $keysAndValues.keySet_0()
            $keyArray = $set.toArray_0()
            $size = $keyArray.Length
            $i = 0
            for (; ($i -lt $size); $i++) {
                $key = $keyArray[$i]
                $value = [JString]::newString_1($keysAndValues.get_1($key))
                $stringBuffer.append_1($key)
                $stringBuffer.append_1($this.sqlStrings.EQUAL_QUOTE)
                $stringBuffer.append_1($this.getValue_1($value))
                $stringBuffer.append_1($this.sqlStrings.CLOSE_QUOTE)
                if (($i -lt [JR]::i32($size - 1))) {
                    $stringBuffer.append_1($this.sqlStrings.AND)
                }
            }
            $sqlStatement = $stringBuffer.toString_0()
            $this.executeSQLStatement_1($sqlStatement)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.putF_3(([JR]::str($this.SUCCESS_SQL_STATEMENT) + $sqlStatement), $this, $this.METHOD_DELETE_WHERE)
            }
        } catch {
            $jcaughtN77181 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN77181, [Exception])) {
                $e = $jcaughtN77181
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGINGERROR)) {
                $this.logUtil.put_4(([JR]::str($this.FAILED_SQL_STATEMENT) + $stringBuffer.toString_0()), $this, $this.METHOD_DELETE_WHERE, $e)
            }
            } else {
                throw $jcaughtN77181
            }
        }
    }
    [void] insert_1($values) {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($this.sqlStrings.INSERT_INTO)
        $stringBuffer.append_1($this.getTableName_0())
        $stringBuffer.append_1($this.sqlStrings.VALUES)
        try {
            $i = 0
            for (; ($i -lt [JR]::i32($values.size_0() - 1)); $i++) {
                $value = $this.getValue_1($values.get_1($i))
                $value = [Replace]::new().jinit_Replace_2($this.sqlStrings.ESCAPE, $this.sqlStrings.DOUBLE_ESCAPE).all_1($value)
                $stringBuffer.append_1($value)
                $stringBuffer.append_1($this.sqlStrings.SINGLE_QUOTE_COMMA_SEP)
            }
            $value = $this.getValue_1($values.get_1([JR]::i32($values.size_0() - 1)))
            $value = [Replace]::new().jinit_Replace_2($this.sqlStrings.ESCAPE, $this.sqlStrings.DOUBLE_ESCAPE).all_1($value)
            $stringBuffer.append_1($value)
            $stringBuffer.append_1($this.INSERT_END)
            $sqlStatement = $stringBuffer.toString_0()
            $this.executeSQLStatement_1($sqlStatement)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.putF_3(([JR]::str($this.SUCCESS_SQL_STATEMENT) + $sqlStatement), $this, $this.INSERT)
            }
        } catch {
            $jcaughtN78395 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN78395, [Exception])) {
                $e = $jcaughtN78395
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGINGERROR)) {
                $this.logUtil.put_4(([JR]::str($this.FAILED_SQL_STATEMENT) + $stringBuffer.toString_0()), $this, $this.INSERT, $e)
            }
            } else {
                throw $jcaughtN78395
            }
        }
    }
    [object] getRow_1($keysAndValues) {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($this.sqlStrings.SELECT_ALL_FROM)
        $stringBuffer.append_1($this.getTableName_0())
        $stringBuffer.append_1($this.sqlStrings.WHERE)
        try {
            $result = $null
            $set = $keysAndValues.keySet_0()
            $keyArray = $set.toArray_0()
            $size = $keyArray.Length
            $index = 0
            for (; ($index -lt $size); $index++) {
                $key = $keyArray[$index]
                $value = [JString]::newString_1($keysAndValues.get_1($key))
                $stringBuffer.append_1($key)
                $stringBuffer.append_1($this.sqlStrings.EQUAL_QUOTE)
                $stringBuffer.append_1($this.getValue_1($value))
                $stringBuffer.append_1($this.sqlStrings.CLOSE_QUOTE)
                if (($index -lt [JR]::i32($size - 1))) {
                    $stringBuffer.append_1($this.sqlStrings.AND)
                }
            }
            $sqlStatement = $stringBuffer.toString_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.putF_3(($this.sqlStrings.SQL_STATEMENT_LABEL + $sqlStatement), $this, $this.METHOD_GET_ROW)
            }
            $rset = $this.executeSQLStatement_1($sqlStatement)
            $resultSetMetaData = $rset.getMetaData_0()
            while ($rset.next_0()) {
                $result = $this.stdUtil.createHashMap_0()
                $columnCount = $resultSetMetaData.getColumnCount_0()
                $index = 1
                for (; ($index -le $columnCount); $index++) {
                    $columnName = $resultSetMetaData.getColumnName_1($index)
                    $field = $rset.getString_1($columnName)
                    $result.put_2($columnName, $field)
                }
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                    $this.logUtil.putF_3(($this.ROW_VALUE_LABEL + $result.toString_0()), $this, $this.METHOD_GET_ROW)
                }
                return $result
            }
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGINGERROR)) {
                $this.logUtil.putF_3($this.NO_RESULTS_IN_RESULT_SET, $this, $this.METHOD_GET_ROW)
            }
            return $null
        } catch {
            $jcaughtN79571 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN79571, [Exception])) {
                $e = $jcaughtN79571
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGINGERROR)) {
                $this.logUtil.put_4(($this.FAILED_SQL_STATEMENT + $stringBuffer), $this, $this.METHOD_GET_ROW, $e)
            }
            return $null
            } else {
                throw $jcaughtN79571
            }
        }
        return $null
    }
    [object] getRows_1($keysAndValues) {
        return $this.getRows_2($keysAndValues, [StringUtil]::getInstance_0().EMPTY_STRING)
        return $null
    }
    [object] getRows_2($keysAndValues, $more) {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($this.sqlStrings.SELECT_ALL_FROM)
        $stringBuffer.append_1($this.getTableName_0())
        $stringBuffer.append_1($this.sqlStrings.WHERE)
        try {
            $rows = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
            $set = $keysAndValues.keySet_0()
            $keyArray = $set.toArray_0()
            $size = $keyArray.Length
            $index = 0
            for (; ($index -lt $size); $index++) {
                $key = $keyArray[$index]
                $value = [JString]::newString_1($keysAndValues.get_1($key))
                $stringBuffer.append_1($key)
                $stringBuffer.append_1($this.sqlStrings.EQUAL_QUOTE)
                $stringBuffer.append_1($this.getValue_1($value))
                $stringBuffer.append_1($this.sqlStrings.CLOSE_QUOTE)
                if (($index -lt [JR]::i32($size - 1))) {
                    $stringBuffer.append_1($this.sqlStrings.AND)
                }
            }
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.putF_3(($this.sqlStrings.SQL_STATEMENT_LABEL + [JR]::str($stringBuffer)), $this, $this.METHOD_GET_ROWS)
            }
            $stringBuffer.append_1($more)
            $sqlStatement = $stringBuffer.toString_0()
            $rset = $this.executeSQLStatement_1($sqlStatement)
            $resultSetMetaData = $rset.getMetaData_0()
            while ($rset.next_0()) {
                $result = $this.stdUtil.createHashMap_0()
                $columnCount = $resultSetMetaData.getColumnCount_0()
                $index = 1
                for (; ($index -le $columnCount); $index++) {
                    $columnName = $resultSetMetaData.getColumnName_1($index)
                    $field = $rset.getString_1($columnName)
                    $result.put_2($columnName, $field)
                }
                $resultAsString = $result.toString_0()
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                    $this.logUtil.putF_3(($this.GET_ROW + $resultAsString), $this, $this.METHOD_GET_ROWS)
                }
                $rows.add_1($result)
            }
            return $rows
        } catch {
            $jcaughtN81617 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN81617, [Exception])) {
                $e = $jcaughtN81617
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGINGERROR)) {
                $this.logUtil.put_4(($this.FAILED_SQL_STATEMENT + $stringBuffer), $this, $this.METHOD_GET_ROWS, $e)
            }
            return $null
            } else {
                throw $jcaughtN81617
            }
        }
        return $null
    }
    [object] getAllRows_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($this.sqlStrings.SELECT_ALL_FROM)
        $stringBuffer.append_1($this.getTableName_0())
        try {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.putF_3(($this.sqlStrings.SQL_STATEMENT_LABEL + [JR]::str($stringBuffer)), $this, $this.METHOD_GET_ALL_ROWS)
            }
            $rows = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
            $sqlStatement = $stringBuffer.toString_0()
            $rset = $this.executeSQLStatement_1($sqlStatement)
            $resultSetMetaData = $rset.getMetaData_0()
            while ($rset.next_0()) {
                $result = $this.stdUtil.createHashMap_0()
                $columnCount = $resultSetMetaData.getColumnCount_0()
                $index = 1
                for (; ($index -le $columnCount); $index++) {
                    $columnName = $resultSetMetaData.getColumnName_1($index)
                    $field = $rset.getString_1($columnName)
                    $result.put_2($columnName, $field)
                }
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                    $this.logUtil.putF_3(($this.ROW_VALUES_LABEL + $result.toString_0()), $this, $this.METHOD_GET_ALL_ROWS)
                }
                $rows.add_1($result)
            }
            return $rows
        } catch {
            $jcaughtN83580 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN83580, [Exception])) {
                $e = $jcaughtN83580
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGINGERROR)) {
                $this.logUtil.put_4(($this.FAILED_SQL_STATEMENT + $stringBuffer), $this, $this.METHOD_GET_ALL_ROWS, $e)
            }
            return $null
            } else {
                throw $jcaughtN83580
            }
        }
        return $null
    }
    [object] getRowsWhereBetween_4($whereKeyValuePairs, $betweenColumn, $smallest, $largest) {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($this.sqlStrings.SELECT_ALL_FROM)
        $stringBuffer.append_1($this.getTableName_0())
        try {
            $rows = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
            $stringBuffer.append_1($this.sqlStrings.WHERE)
            $set = $whereKeyValuePairs.keySet_0()
            $key = $null
            $value = $null
            $keyArray = $set.toArray_0()
            $size = $keyArray.Length
            $index = 0
            for (; ($index -lt $size); $index++) {
                $key = $keyArray[$index]
                $value = $whereKeyValuePairs.get_1($key)
                $stringBuffer.append_1($key)
                $stringBuffer.append_1($this.sqlStrings.EQUAL_QUOTE)
                $stringBuffer.append_1($this.getValue_1($value))
                $stringBuffer.append_1($this.sqlStrings.CLOSE_QUOTE)
                $stringBuffer.append_1($this.sqlStrings.AND)
            }
            $stringBuffer.append_1($betweenColumn)
            $stringBuffer.append_1($this.sqlStrings.MORE_THAN_QUOTE)
            $stringBuffer.append_1($smallest)
            $stringBuffer.append_1($this.sqlStrings.CLOSE_QUOTE)
            $stringBuffer.append_1($this.sqlStrings.AND)
            $stringBuffer.append_1($betweenColumn)
            $stringBuffer.append_1($this.sqlStrings.LESS_THAN_QUOTE)
            $stringBuffer.append_1($largest)
            $stringBuffer.append_1($this.sqlStrings.CLOSE_QUOTE)
            $sqlStatement = $stringBuffer.toString_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.putF_3(($this.sqlStrings.SQL_STATEMENT_LABEL + $sqlStatement), $this, $this.METHOD_GET_ROWS_WHERE_BETWEEN)
            }
            $rset = $this.executeSQLStatement_1($sqlStatement)
            $resultSetMetaData = $rset.getMetaData_0()
            $result = $null
            $columnNames = $null
            $columnCount = 0
            $columnName = $null
            $field = $null
            while ($rset.next_0()) {
                $result = $this.stdUtil.createHashMap_0()
                $columnNames = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
                $columnCount = $resultSetMetaData.getColumnCount_0()
                $index = 1
                for (; ($index -le $columnCount); $index++) {
                    $columnName = $resultSetMetaData.getColumnName_1($index)
                    $field = $rset.getString_1($columnName)
                    $result.put_2($columnName, $field)
                }
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                    $this.logUtil.putF_3(($this.ROW_VALUE_LABEL + $result.toString_0()), $this, $this.METHOD_GET_ROWS_WHERE_BETWEEN)
                }
                $rows.add_1($result)
            }
            return $rows
        } catch {
            $jcaughtN84786 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN84786, [Exception])) {
                $e = $jcaughtN84786
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGINGERROR)) {
                $this.logUtil.put_4(($this.FAILED_SQL_STATEMENT + $stringBuffer), $this, $this.METHOD_GET_ROWS_WHERE_BETWEEN, $e)
            }
            return $null
            } else {
                throw $jcaughtN84786
            }
        }
        return $null
    }
    [object] getRowsWhereBetween_3($betweenColumn, $smallest, $largest) {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($this.sqlStrings.SELECT_ALL_FROM)
        $stringBuffer.append_1($this.getTableName_0())
        try {
            $rows = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
            $stringBuffer.append_1($this.sqlStrings.WHERE)
            $stringBuffer.append_1($betweenColumn)
            $stringBuffer.append_1($this.sqlStrings.MORE_THAN_QUOTE)
            $stringBuffer.append_1($smallest)
            $stringBuffer.append_1($this.sqlStrings.CLOSE_QUOTE)
            $stringBuffer.append_1($this.sqlStrings.AND)
            $stringBuffer.append_1($betweenColumn)
            $stringBuffer.append_1($this.sqlStrings.LESS_THAN_QUOTE)
            $stringBuffer.append_1($largest)
            $stringBuffer.append_1($this.sqlStrings.CLOSE_QUOTE)
            $sqlStatement = $stringBuffer.toString_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.putF_3(($this.sqlStrings.SQL_STATEMENT_LABEL + $sqlStatement), $this, $this.METHOD_GET_ROWS_WHERE_BETWEEN)
            }
            $rset = $this.executeSQLStatement_1($sqlStatement)
            $resultSetMetaData = $rset.getMetaData_0()
            $columnName = $null
            $field = $null
            $result = $null
            $columnNames = $null
            $columnCount = 0
            while ($rset.next_0()) {
                $result = $this.stdUtil.createHashMap_0()
                $columnNames = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
                $columnCount = $resultSetMetaData.getColumnCount_0()
                $index = 1
                for (; ($index -le $columnCount); $index++) {
                    $columnName = $resultSetMetaData.getColumnName_1($index)
                    $field = $rset.getString_1($columnName)
                    $result.put_2($columnName, $field)
                }
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                    $this.logUtil.putF_3(($this.ROW_VALUE_LABEL + $result.toString_0()), $this, $this.METHOD_GET_ROWS_WHERE_BETWEEN)
                }
                $rows.add_1($result)
            }
            return $rows
        } catch {
            $jcaughtN87153 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN87153, [Exception])) {
                $e = $jcaughtN87153
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGINGERROR)) {
                $this.logUtil.put_4(($this.FAILED_SQL_STATEMENT + $stringBuffer), $this, $this.METHOD_GET_ROWS_WHERE_BETWEEN, $e)
            }
            return $null
            } else {
                throw $jcaughtN87153
            }
        }
        return $null
    }
}


