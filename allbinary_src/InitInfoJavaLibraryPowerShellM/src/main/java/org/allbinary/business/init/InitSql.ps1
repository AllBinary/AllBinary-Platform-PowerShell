# Generated Code Do Not Modify
# package org.allbinary.business.init

class InitSql : JObject {
    [object] $stringUtil = $null
    [object] $commonSeps = $null
    [object] $sqlTypeStrings = $null
    [object] $sqlStrings = $null
    [object] $stdUtil = $null
    [object] $INSERT = $null
    [object] $UPDATE = $null
    [object] $databaseConnectionInfoInterface = $null
    [object] $userid = $null
    [object] $password = $null
    [object] $tableName = $null
    [object] $conn = $null
    [object] $useridAndPassword = $false
    [object] $SUCCESS_SQL_STATEMENT = $null
    [object] $FAILED_SQL_STATEMENT = $null
    [object] $INIT_SQL = $null
    [object] $commonStrings = $null
    [object] $EQUAL_QUOTE = $null
    [object] $METHOD_GET_ROW = $null
    [object] $METHOD_UPDATE_WHERE = $null
    [object] $ROW_VALUE_LABEL = $null
    [object] $NO_RESULTS_IN_RESULT_SET = $null
    [object] $INSERT_END = $null

    [void] initFields_InitSql() {
        $this.stringUtil = [StringUtil]::getInstance_0()
        $this.commonSeps = [CommonSeps]::getInstance_0()
        $this.sqlTypeStrings = [SqlTypeStrings]::getInstance_0()
        $this.sqlStrings = [SqlStrings]::getInstance_0()
        $this.stdUtil = [StdUtil]::getInstance_0()
        $this.INSERT = 'insert'
        $this.UPDATE = 'update'
        $this.SUCCESS_SQL_STATEMENT = "Success`nSQL Statement: "
        $this.FAILED_SQL_STATEMENT = "Failed`nSQL Statement: "
        $this.INIT_SQL = 'InitSql'
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.EQUAL_QUOTE = "=`""
        $this.METHOD_GET_ROW = 'getRow()'
        $this.METHOD_UPDATE_WHERE = 'updateWhere()'
        $this.ROW_VALUE_LABEL = 'Row Value: '
        $this.NO_RESULTS_IN_RESULT_SET = 'No Results in ResultSet'
        $this.INSERT_END = ''')'
    }
    [object] jinit_InitSql_1($databaseConnectionInfoInterface_l) {
        $this.jinit_JObject_0()
        $this.initFields_InitSql()
        $this.setDatabaseConnectionInfoInterface_1($databaseConnectionInfoInterface_l)
        return $this
    }
    [void] setTable_1($tableName_l) {
        $this.tableName = $tableName_l
    }
    [void] setDatabaseConnectionInfoInterface_1($databaseConnectionInfoInterface_l) {
        $this.databaseConnectionInfoInterface = $databaseConnectionInfoInterface_l
    }
    [object] createTable_1($tableData) {
        try {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1('Creating Table: ')
            $stringBuffer.append_1($tableData)
            [PreLogUtil]::put_3($stringBuffer.toString_0(), $this.INIT_SQL, 'createTable()')
            $this.executeSQLStatement_1($tableData)
            return $true
        } catch {
            $jcaughtN75521 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN75521, [Exception])) {
                $e = $jcaughtN75521
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGINGERROR)) {
                [PreLogUtil]::putOE_4($this.commonStrings.EXCEPTION, $this.INIT_SQL, 'createTable()', $e)
            }
            return $false
            } else {
                throw $jcaughtN75521
            }
        }
        return $null
    }
    [object] dropTable_0() {
        $sqlStatement = ($this.sqlStrings.DROP_TABLE + $this.tableName)
        try {
            $this.executeSQLStatement_1($sqlStatement)
            return $true
        } catch {
            $jcaughtN75992 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN75992, [Exception])) {
                $e = $jcaughtN75992
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGINGERROR)) {
                [PreLogUtil]::putOE_4($this.commonStrings.EXCEPTION, $this.INIT_SQL, 'dropTables()', $e)
            }
            return $false
            } else {
                throw $jcaughtN75992
            }
        }
        return $null
    }
    [object] getRow_1($keysAndValues) {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($this.sqlStrings.SELECT_ALL_FROM)
        $stringBuffer.append_1($this.tableName)
        $stringBuffer.append_1($this.sqlStrings.WHERE)
        try {
            $result = $null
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
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                [PreLogUtil]::put_3(($this.sqlStrings.SQL_STATEMENT_LABEL + $sqlStatement), $this.INIT_SQL, $this.METHOD_GET_ROW)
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
                    [PreLogUtil]::put_3(($this.ROW_VALUE_LABEL + $result.toString_0()), $this.INIT_SQL, $this.METHOD_GET_ROW)
                }
                return $result
            }
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGINGERROR)) {
                [PreLogUtil]::put_3($this.NO_RESULTS_IN_RESULT_SET, $this.INIT_SQL, $this.METHOD_GET_ROW)
            }
            return $null
        } catch {
            $jcaughtN76383 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN76383, [Exception])) {
                $e = $jcaughtN76383
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGINGERROR)) {
                [PreLogUtil]::putOE_4(($this.FAILED_SQL_STATEMENT + [JR]::str($stringBuffer)), $this.INIT_SQL, $this.METHOD_GET_ROW, $e)
            }
            return $null
            } else {
                throw $jcaughtN76383
            }
        }
        return $null
    }
    [void] updateWhere_3($key, $value, $updatedKeyValuePairs) {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($this.sqlStrings.UPDATE)
        $stringBuffer.append_1($this.tableName)
        $stringBuffer.append_1($this.sqlStrings.SET)
        try {
            $columnArray = $updatedKeyValuePairs.keySet_0().toArray_0()
            $size = $columnArray.Length
            $i = 0
            for (; ($i -lt $size); $i++) {
                $columnName = $columnArray[$i].toString_0()
                $stringBuffer.append_1($this.commonSeps.SPACE)
                $stringBuffer.append_1($columnName)
                $stringBuffer.append_1($this.EQUAL_QUOTE)
                $columnValue = $updatedKeyValuePairs.get_1($columnName)
                if (([JR]::isNull($columnValue))) {
                    $columnValue = $this.stringUtil.EMPTY_STRING
                } else {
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
                [PreLogUtil]::put_3(($this.SUCCESS_SQL_STATEMENT + $sqlStatement), $this.INIT_SQL, $this.METHOD_UPDATE_WHERE)
            }
        } catch {
            $jcaughtN78269 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN78269, [Exception])) {
                $e = $jcaughtN78269
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGINGERROR)) {
                [PreLogUtil]::putOE_4(($this.FAILED_SQL_STATEMENT + [JR]::str($stringBuffer)), $this.INIT_SQL, $this.METHOD_UPDATE_WHERE, $e)
            }
            } else {
                throw $jcaughtN78269
            }
        }
    }
    [void] insert_1($values) {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($this.sqlStrings.INSERT_INTO)
        $stringBuffer.append_1($this.tableName)
        $stringBuffer.append_1($this.sqlStrings.VALUES)
        try {
            $size = $values.size_0()
            $i = 0
            for (; ($i -lt [JR]::i32($size - 1)); $i++) {
                $value = $this.getValue_1($values.get_1($i))
                $stringBuffer.append_1($value)
                $stringBuffer.append_1($this.sqlStrings.SINGLE_QUOTE_COMMA_SEP)
            }
            $value = $this.getValue_1($values.get_1([JR]::i32($values.size_0() - 1)))
            $stringBuffer.append_1($value)
            $stringBuffer.append_1($this.INSERT_END)
            $sqlStatement = $stringBuffer.toString_0()
            $this.executeSQLStatement_1($sqlStatement)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                [PreLogUtil]::put_3(($this.SUCCESS_SQL_STATEMENT + $sqlStatement), $this.INIT_SQL, $this.INSERT)
            }
        } catch {
            $jcaughtN79726 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN79726, [Exception])) {
                $e = $jcaughtN79726
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGINGERROR)) {
                [PreLogUtil]::putOE_4(($this.FAILED_SQL_STATEMENT + $stringBuffer.toString_0()), $this.INIT_SQL, $this.INSERT, $e)
            }
            } else {
                throw $jcaughtN79726
            }
        }
    }
    [object] getValue_1($value) {
        if ([StringValidationUtil]::getInstance_0().isEmpty_1($value)) {
            return $this.stringUtil.EMPTY_STRING
        } else {
            return $value
        }
        return $null
    }
    [object] executeSQLStatement_1($statement) {
        try {
            if (([JR]::isNull($this.conn))) {
                $this.initialize_0()
            }
            $stmt = $this.conn.createStatement_0()
            $stmt.execute_1($statement)
            $rset = $stmt.getResultSet_0()
            $stmt.close_0()
            return $rset
        } catch {
            $jcaughtN80762 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN80762, [SQLException])) {
                $e = $jcaughtN80762
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGINGERROR)) {
                [PreLogUtil]::putOE_4($this.commonStrings.EXCEPTION, $this.INIT_SQL, 'executeSQLStatement()', $e)
            }
            throw [JR]::throwable($e)
            } elseif ([JR]::instanceOf($jcaughtN80762, [Exception])) {
                $e = $jcaughtN80762
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGINGERROR)) {
                [PreLogUtil]::putOE_4($this.commonStrings.EXCEPTION, $this.INIT_SQL, 'executeSQLStatement()', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN80762
            }
        }
        return $null
    }
    [void] createConnection_0() {
        try {
            if (($this.useridAndPassword -eq $true)) {
                $this.conn = [DriverManager]::getConnection_3($this.databaseConnectionInfoInterface.getUrl_0(), $this.userid, $this.password)
            } else {
                $this.conn = [DriverManager]::getConnection_1($this.databaseConnectionInfoInterface.getUrl_0())
            }
        } catch {
            $jcaughtN81374 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN81374, [SQLException])) {
                $se = $jcaughtN81374
            [PreLogUtil]::putOE_4($this.commonStrings.EXCEPTION, $this.INIT_SQL, 'createConnection()', $se)
            throw [JR]::throwable($se)
            } else {
                throw $jcaughtN81374
            }
        }
    }
    [void] initialize_0() {
        try {
            try {
                $jdbcDriver = $this.databaseConnectionInfoInterface.getJdbcDriver_0()
                [PreLogUtil]::put_3([StringMaker]::new().jinit_StringMaker_0().append_1('Loading DbConnnectionInfo: ').append_1([JR]::getClass($this.databaseConnectionInfoInterface).getName_0()).append_1(' Driver: ').append_1($jdbcDriver).toString_0(), $this.INIT_SQL, 'initialize()')
                [JClass]::forName_1($jdbcDriver).newInstance_0()
            } catch {
                $jcaughtN81710 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN81710, [Exception])) {
                    $e = $jcaughtN81710
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGINGERROR)) {
                    [PreLogUtil]::putOE_4(('LoadDriver Failed: ' + $this.databaseConnectionInfoInterface.getJdbcDriver_0()), $this.INIT_SQL, 'initialize()', $e)
                }
                throw [JR]::throwable($e)
                } else {
                    throw $jcaughtN81710
                }
            }
            if ((([JR]::isNull($this.userid)) -and ([JR]::isNull($this.password)))) {
                $this.useridAndPassword = $true
            }
            $this.createConnection_0()
        } catch {
            $jcaughtN81702 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN81702, [Exception])) {
                $se = $jcaughtN81702
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGINGERROR)) {
                [PreLogUtil]::putOE_4($this.commonStrings.EXCEPTION, $this.INIT_SQL, 'initialize()', $se)
            }
            throw [JR]::throwable($se)
            } else {
                throw $jcaughtN81702
            }
        }
    }
    [object] getDatabaseConnectionInfoInterface_0() {
        return $this.databaseConnectionInfoInterface
        return $null
    }
}


