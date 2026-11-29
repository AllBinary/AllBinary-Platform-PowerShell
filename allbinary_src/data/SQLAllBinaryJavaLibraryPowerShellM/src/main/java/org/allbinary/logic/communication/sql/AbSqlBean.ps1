# Generated Code Do Not Modify
# package org.allbinary.logic.communication.sql

class AbSqlBean : AbSqlRow {
    [object] $logUtil = $null
    [object] $METHOD_GET_FIELD = $null
    [object] $METHOD_IS_SUBSET_OF_ENTRY = $null

    [void] initFields_AbSqlBean() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.METHOD_GET_FIELD = 'getField'
        $this.METHOD_IS_SUBSET_OF_ENTRY = 'isSubsetOfEntry'
    }
    [object] jinit_AbSqlBean_1($databaseConnectionInfoInterface_l) {
        $this.jinit_AbSqlRow_1($databaseConnectionInfoInterface_l)
        $this.initFields_AbSqlBean()
        return $this
    }
    [object] getField_3($key, $value, $requestedField) {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($this.sqlStrings.SELECT)
        $stringBuffer.append_1($requestedField)
        $stringBuffer.append_1($this.sqlStrings.FROM)
        $stringBuffer.append_1($this.getTableName_0())
        $stringBuffer.append_1($this.sqlStrings.WHERE)
        $stringBuffer.append_1($key)
        $stringBuffer.append_1($this.sqlStrings.EQUAL_QUOTE)
        $stringBuffer.append_1($value)
        $stringBuffer.append_1($this.sqlStrings.CLOSE_QUOTE)
        $sqlStatement = $stringBuffer.toString_0()
        try {
            $field = $this.stringUtil.EMPTY_STRING
            $rset = $this.executeSQLStatement_1($sqlStatement)
            while ($rset.next_0()) {
                $field = $rset.getString_1($requestedField)
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                    $stringBuffer.delete_2(0, $stringBuffer.length_0())
                    $stringBuffer.append_1($this.sqlStrings.SQL_STATEMENT_LABEL)
                    $stringBuffer.append_1($sqlStatement)
                    $stringBuffer.append_1($this.sqlStrings.FIELD_VALUE)
                    $stringBuffer.append_1($field)
                    $this.logUtil.putF_3($stringBuffer.toString_0(), $this, $this.METHOD_GET_FIELD)
                }
                return $field
            }
            return $null
        } catch {
            $jcaughtN72023 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72023, [Exception])) {
                $e = $jcaughtN72023
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGINGERROR)) {
                $this.logUtil.put_4(([JR]::str($this.FAILED_SQL_STATEMENT) + $sqlStatement), $this, $this.METHOD_GET_FIELD, $e)
            }
            return ([JR]::str($this.FAILED_SQL_STATEMENT) + $sqlStatement)
            } else {
                throw $jcaughtN72023
            }
        }
        return $null
    }
    [object] getField_2($keysAndValues, $requestedField) {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($this.sqlStrings.SELECT)
        $stringBuffer.append_1($requestedField)
        $stringBuffer.append_1($this.sqlStrings.FROM)
        $stringBuffer.append_1($this.getTableName_0())
        $stringBuffer.append_1($this.sqlStrings.WHERE)
        try {
            $field = $this.stringUtil.EMPTY_STRING
            $set = $keysAndValues.keySet_0()
            $keyArray = $set.toArray_0()
            $size = $keyArray.Length
            $key = $null
            $value = $null
            $i = 0
            for (; ($i -lt $size); $i++) {
                $key = $keyArray[$i]
                $value = [JString]::newString_1($keysAndValues.get_1($key))
                $stringBuffer.append_1($key)
                $stringBuffer.append_1($this.sqlStrings.EQUAL_QUOTE)
                $stringBuffer.append_1($value)
                $stringBuffer.append_1($this.sqlStrings.CLOSE_QUOTE)
                if (($i -lt [JR]::i32($size - 1))) {
                    $stringBuffer.append_1($this.sqlStrings.AND)
                }
            }
            $sqlStatement = $stringBuffer.toString_0()
            $rset = $this.executeSQLStatement_1($sqlStatement)
            while ($rset.next_0()) {
                $field = $rset.getString_1($requestedField)
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                    $stringBuffer.delete_2(0, $stringBuffer.length_0())
                    $stringBuffer.append_1($this.sqlStrings.SQL_STATEMENT_LABEL)
                    $stringBuffer.append_1($sqlStatement)
                    $stringBuffer.append_1($this.sqlStrings.FIELD_VALUE)
                    $stringBuffer.append_1($field)
                    $this.logUtil.putF_3($stringBuffer.toString_0(), $this, $this.METHOD_GET_FIELD)
                }
                return $field
            }
            return $null
        } catch {
            $jcaughtN73062 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN73062, [Exception])) {
                $e = $jcaughtN73062
            $sqlStatement = $stringBuffer.toString_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGINGERROR)) {
                $this.logUtil.put_4(([JR]::str($this.FAILED_SQL_STATEMENT) + $sqlStatement), $this, $this.METHOD_GET_FIELD, $e)
            }
            return ([JR]::str($this.FAILED_SQL_STATEMENT) + $sqlStatement)
            } else {
                throw $jcaughtN73062
            }
        }
        return $null
    }
    [object] isSubsetOfEntry_3($key, $value, $columnsAndValues) {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($this.sqlStrings.SELECT)
        try {
            $keyArray = $columnsAndValues.keySet_0().toArray_0()
            $size = $keyArray.Length
            $stringBuffer.append_1($this.commonSeps.SPACE)
            $stringBuffer.append_1($key)
            $i = 0
            for (; ($i -lt $size); $i++) {
                $stringBuffer.append_1($this.commonSeps.SPACE)
                $stringBuffer.append_1($keyArray[$i].toString_0())
            }
            $stringBuffer.append_1($this.sqlStrings.FROM)
            $stringBuffer.append_1($this.getTableName_0())
            $stringBuffer.append_1($this.sqlStrings.WHERE)
            $stringBuffer.append_1($key)
            $stringBuffer.append_1($this.sqlStrings.EQUAL_QUOTE)
            $stringBuffer.append_1($value)
            $stringBuffer.append_1($this.sqlStrings.CLOSE_QUOTE)
            $sqlStatement = $stringBuffer.toString_0()
            $rset = $this.executeSQLStatement_1($sqlStatement)
            $columnName = $null
            $field = $null
            while ($rset.next_0()) {
                $keyArray2 = $columnsAndValues.keySet_0().toArray_0()
                $size2 = $keyArray2.Length
                $i = 0
                for (; ($i -lt $size2); $i++) {
                    $columnName = $keyArray2[$i].toString_0()
                    $field = $rset.getObject_1($columnName).toString_0()
                    if (($field.compareTo_1($columnsAndValues.get_1($columnName)) -ne 0)) {
                        return [GLOBALS2]::NOTASUBSET
                    }
                }
            }
            if ((-not [JR]::eq($rset.getRow_0(), 1))) {
                return [GLOBALS2]::NOTASUBSET
            } else {
                return [GLOBALS2]::ISASUBSET
            }
        } catch {
            $jcaughtN74656 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN74656, [Exception])) {
                $e = $jcaughtN74656
            $sqlStatement = $stringBuffer.toString_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGINGERROR)) {
                $this.logUtil.put_4(([JR]::str($this.FAILED_SQL_STATEMENT) + $sqlStatement), $this, $this.METHOD_IS_SUBSET_OF_ENTRY, $e)
            }
            return ([JR]::str($this.FAILED_SQL_STATEMENT) + $sqlStatement)
            } else {
                throw $jcaughtN74656
            }
        }
        return $null
    }
}


