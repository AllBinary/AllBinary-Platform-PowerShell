# Generated Code Do Not Modify
# package org.allbinary.logic.communication.sql

class AbSqlBasic : JObject {
    [object] $logUtil = $null
    [object] $sqlConnectionPool = $null
    [object] $databaseConnectionInfoInterface = $null
    [object] $connectAttemptCounter = 0
    [object] $conn = $null
    [object] $stringUtil = $null
    [object] $commonStrings = $null
    [object] $commonSeps = $null
    [object] $stdUtil = $null
    [object] $sqlTypeStrings = $null
    [object] $sqlStrings = $null
    [object] $INSERT = $null
    [object] $UPDATE = $null
    [object] $FAILED_SQL_STATEMENT = $null
    [object] $SUCCESS_SQL_STATEMENT = $null
    [object] $METHOD_EXECUTED_SQL_STATEMENT = $null
    [object] $METHOD_CREATE = $null
    [object] $DATABASE_CREATED_LABEL = $null
    [object] $DATABASE_CREATION_FAILED_LABEL = $null
    [object] $SQL_CONNECTION_FAILED = $null
    [object] $SQL_CONNECTION_RETRYING = $null
    [object] $SQL_CONNECTION_RETRY = $null
    [object] $METHOD_CREATE_CONNECTION = $null
    [object] $METHOD_INITIALIZE = $null
    [object] $LOAD_JDBC_DRIVER_FAILED_LABEL = $null

    [void] initFields_AbSqlBasic() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.sqlConnectionPool = [SqlConnectionPool]::getInstance_0()
        $this.stringUtil = [StringUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.commonSeps = [CommonSeps]::getInstance_0()
        $this.stdUtil = [StdUtil]::getInstance_0()
        $this.sqlTypeStrings = [SqlTypeStrings]::getInstance_0()
        $this.sqlStrings = [SqlStrings]::getInstance_0()
        $this.INSERT = 'insert'
        $this.UPDATE = 'update'
        $this.FAILED_SQL_STATEMENT = "Failed`nSQL Statement: "
        $this.SUCCESS_SQL_STATEMENT = "Success`nSQL Statement: "
        $this.METHOD_EXECUTED_SQL_STATEMENT = 'executedSQLStatement'
        $this.METHOD_CREATE = 'create'
        $this.DATABASE_CREATED_LABEL = 'Database Created: '
        $this.DATABASE_CREATION_FAILED_LABEL = 'Database Creation Failed: '
        $this.SQL_CONNECTION_FAILED = 'SQL Connection Failed'
        $this.SQL_CONNECTION_RETRYING = 'SQL Connection Retrying'
        $this.SQL_CONNECTION_RETRY = 'SQL Connection Retry'
        $this.METHOD_CREATE_CONNECTION = 'createConnection()'
        $this.METHOD_INITIALIZE = 'initialize'
        $this.LOAD_JDBC_DRIVER_FAILED_LABEL = 'Load JDBC Driver Failed: '
    }
    [object] jinit_AbSqlBasic_1($databaseConnectionInfoInterface_l) {
        $this.jinit_JObject_0()
        $this.initFields_AbSqlBasic()
        $this.databaseConnectionInfoInterface = $databaseConnectionInfoInterface_l
        $this.connectAttemptCounter = 0
        $this.conn = $null
        return $this
    }
    [object] executeSQLStatement_1($statement) {
        try {
            $this.initialize_0()
            $stmt = $this.conn.createStatement_0()
            $stmt.execute_1($statement)
            $rset = $stmt.getResultSet_0()
            $stmt.close_0()
            $tempConnection = $this.conn
            $this.conn = $null
            $this.sqlConnectionPool.add_2($this.getDatabaseConnectionInfoInterface_0().getUrl_0(), $tempConnection)
            return $rset
        } catch {
            $jcaughtN76133 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN76133, [SQLException])) {
                $e = $jcaughtN76133
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGINGERROR)) {
                $this.logUtil.put_4(($this.FAILED_SQL_STATEMENT + $statement), $this, $this.METHOD_EXECUTED_SQL_STATEMENT, $e)
            }
            $this.conn.close_0()
            $this.conn = $null
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN76133
            }
        }
        return $null
    }
    [object] create_1($databaseName) {
        try {
            $this.executeSQLStatement_1(($this.sqlStrings.CREATE_DATABASE + $databaseName))
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.putF_3(($this.DATABASE_CREATED_LABEL + $databaseName), $this, $this.METHOD_CREATE)
            }
            return ($databaseName + $this.sqlStrings.CREATE_RETURN)
        } catch {
            $jcaughtN76729 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN76729, [Exception])) {
                $e = $jcaughtN76729
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGINGERROR)) {
                $this.logUtil.put_4(($this.DATABASE_CREATION_FAILED_LABEL + $databaseName), $this, $this.METHOD_CREATE, $e)
            }
            return ($this.DATABASE_CREATION_FAILED_LABEL + $databaseName)
            } else {
                throw $jcaughtN76729
            }
        }
        return $null
    }
    [void] createConnection_0() {
        try {
            $this.conn = $this.sqlConnectionPool.get_1($this.getDatabaseConnectionInfoInterface_0().getUrl_0())
        } catch {
            $jcaughtN77202 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN77202, [SQLException])) {
                $se = $jcaughtN77202
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGINGERROR)) {
                $this.logUtil.put_4($this.SQL_CONNECTION_RETRYING, $this, $this.METHOD_CREATE_CONNECTION, $se)
            }
            try {
                [Thread]::currentThread_0().sleep_1(2000)
                if (($this.connectAttemptCounter -lt 10)) {
                    $this.connectAttemptCounter++
                    $this.initialize_0()
                }
            } catch {
                $jcaughtN77405 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN77405, [Exception])) {
                    $e = $jcaughtN77405
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGINGERROR)) {
                    $this.logUtil.put_4(($this.SQL_CONNECTION_RETRY + $se.getMessage_0()), $this, $this.METHOD_CREATE_CONNECTION, $e)
                }
                } else {
                    throw $jcaughtN77405
                }
            }
            } else {
                throw $jcaughtN77202
            }
        }
    }
    [void] initialize_0() {
        try {
            if ($true) {
                try {
                    $loader = [Thread]::currentThread_0().getContextClassLoader_0()
                    $jdbcDriverClass = $loader.loadClass_1($this.getDatabaseConnectionInfoInterface_0().getJdbcDriver_0())
                    $jdbcDriverClass.newInstance_0()
                } catch {
                    $jcaughtN77762 = [JR]::caught($_)
                    if ([JR]::instanceOf($jcaughtN77762, [Exception])) {
                        $e = $jcaughtN77762
                    if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGINGERROR)) {
                        $this.logUtil.put_4(($this.LOAD_JDBC_DRIVER_FAILED_LABEL + $this.getDatabaseConnectionInfoInterface_0().getJdbcDriver_0()), $this, $this.METHOD_INITIALIZE, $e)
                    }
                    } else {
                        throw $jcaughtN77762
                    }
                }
            }
            $this.createConnection_0()
        } catch {
            $jcaughtN77745 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN77745, [Exception])) {
                $se = $jcaughtN77745
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGINGERROR)) {
                $this.logUtil.put_4($this.SQL_CONNECTION_FAILED, $this, $this.METHOD_INITIALIZE, $se)
            }
            } else {
                throw $jcaughtN77745
            }
        }
    }
    [object] getDatabaseConnectionInfoInterface_0() {
        return $this.databaseConnectionInfoInterface
        return $null
    }
    [void] setDatabaseConnectionInfoInterface_1($databaseConnectionInfoInterface_l) {
        $this.databaseConnectionInfoInterface = $databaseConnectionInfoInterface_l
    }
}


