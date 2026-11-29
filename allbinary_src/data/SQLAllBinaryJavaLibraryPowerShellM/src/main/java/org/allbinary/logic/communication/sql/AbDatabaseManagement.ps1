# Generated Code Do Not Modify
# package org.allbinary.logic.communication.sql

class AbDatabaseManagement : AbSqlBean {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $sqlCommandLog = $null
    [object] $GRANT_ALL = $null
    [object] $DOT_STAR = $null
    [object] $TO = $null
    [object] $AT_LOCALHOST = $null
    [object] $IDENTIFIED_BY = $null
    [object] $WITH_GRANT_OPTION = $null
    [object] $FAILED = $null
    [object] $GET_HOST_NAME = $null
    [object] $METHOD_ADD_USER = $null
    [object] $METHOD_ADD_USERS = $null
    [object] $METHOD_ADD_DB = $null
    [object] $METHOD_ADD_DATABASES = $null
    [object] $METHOD_ADD_TABLES = $null
    [object] $UNABLE_TO_CREATE_USER = $null
    [object] $UNABLE_TO_CREATE_DATABASE = $null
    [object] $UNABLE_TO_CREATE_TABLES = $null
    [object] $ADD_TABLES_RESULTS_LABEL = $null

    [void] initFields_AbDatabaseManagement() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.sqlCommandLog = [StringMaker]::new().jinit_StringMaker_0()
        $this.GRANT_ALL = 'GRANT SELECT, INSERT, UPDATE, DELETE, CREATE, DROP, INDEX, ALTER ON '
        $this.DOT_STAR = '.*'
        $this.TO = ' TO '
        $this.AT_LOCALHOST = '@localhost'
        $this.IDENTIFIED_BY = ' IDENTIFIED BY '''
        $this.WITH_GRANT_OPTION = ''' WITH GRANT OPTION'
        $this.FAILED = 'Failed'
        $this.GET_HOST_NAME = 'getHostName()'
        $this.METHOD_ADD_USER = 'addUser()'
        $this.METHOD_ADD_USERS = 'addUsers()'
        $this.METHOD_ADD_DB = 'addDb()'
        $this.METHOD_ADD_DATABASES = 'addDatabases()'
        $this.METHOD_ADD_TABLES = 'addTables()'
        $this.UNABLE_TO_CREATE_USER = 'Unable to Create User: '
        $this.UNABLE_TO_CREATE_DATABASE = 'Unable to Create Database: '
        $this.UNABLE_TO_CREATE_TABLES = 'Unable to Create Tables'
        $this.ADD_TABLES_RESULTS_LABEL = 'Add Table Results: '
    }
    [object] jinit_AbDatabaseManagement_1([object]$databaseConnectionInfoInterface) {
        $this.jinit_AbSqlBean_1($databaseConnectionInfoInterface)
        $this.initFields_AbDatabaseManagement()
        return $this
    }
    [object] jinit_AbDatabaseManagement_1([object]$connectionInfo) {
        $this.jinit_AbSqlBean_1($connectionInfo)
        $this.initFields_AbDatabaseManagement()
        return $this
    }
    [object] getHostName_0() {
        try {
            $addr = [InetAddress]::getLocalHost_0()
            return $addr.getHostName_0()
        } catch {
            $jcaughtN71333 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71333, [Exception])) {
                $e = $jcaughtN71333
            $this.logUtil.put_4($this.FAILED, $this, $this.GET_HOST_NAME, $e)
            return $null
            } else {
                throw $jcaughtN71333
            }
        }
        return $null
    }
    [object] addDbUser_4($hostName, $db, $userName, $password) {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($this.GRANT_ALL)
        $stringBuffer.append_1($db)
        $stringBuffer.append_1($this.DOT_STAR)
        $stringBuffer.append_1($this.TO)
        $stringBuffer.append_1($userName)
        $stringBuffer.append_1($hostName)
        $stringBuffer.append_1($this.IDENTIFIED_BY)
        $stringBuffer.append_1($password)
        $stringBuffer.append_1($this.WITH_GRANT_OPTION)
        $sqlStatement = $stringBuffer.toString_0()
        $this.sqlCommandLog.append_1($sqlStatement)
        $this.sqlCommandLog.append_1($this.commonSeps.NEW_LINE)
        ([AbSqlBean]$this).executeSQLStatement_1($sqlStatement)
        return $true
        return $null
    }
    [object] addDbUser_3($db, $userName, $password) {
        try {
            $this.addDbUser_4($this.AT_LOCALHOST, $db, $userName, $password)
            $hostName = $this.getHostName_0()
            if ((-not [JR]::isNull($hostName))) {
                $this.addDbUser_4($hostName, $db, $userName, $password)
            }
            return $true
        } catch {
            $jcaughtN72135 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72135, [Exception])) {
                $e = $jcaughtN72135
            $this.logUtil.put_4(($this.UNABLE_TO_CREATE_USER + $userName), $this, $this.METHOD_ADD_USER, $e)
            return $false
            } else {
                throw $jcaughtN72135
            }
        }
        return $null
    }
    [object] addDb_1($db) {
        try {
            $sqlStatement = ($this.sqlStrings.CREATE_DATABASE + $db)
            $this.sqlCommandLog.append_1($sqlStatement)
            $this.sqlCommandLog.append_1($this.commonSeps.NEW_LINE)
            ([AbSqlBean]$this).executeSQLStatement_1($sqlStatement)
            return $true
        } catch {
            $jcaughtN72513 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72513, [Exception])) {
                $e = $jcaughtN72513
            $this.logUtil.put_4(($this.UNABLE_TO_CREATE_DATABASE + $db), $this, $this.METHOD_ADD_DB, $e)
            return $false
            } else {
                throw $jcaughtN72513
            }
        }
        return $null
    }
}


