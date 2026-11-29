# Generated Code Do Not Modify
# package org.allbinary.logic.communication.sql.connection.pool

class SqlConnectionPool : JObject {
    [object] $logUtil = $null
    [object] $stdUtil = $null
    [object] $connectionHashMap = $null
    [object] $FIRST_NEW_CONNECTION_CREATED = $null
    [object] $FIRST = $null
    [object] $NEW_CONNECTION_FOR = $null
    [object] $CREATED = $null
    [object] $NUMBER_OF_SQL_CONNECTIONS_FOR = $null
    [object] $NUMBER_OF_SQL_CONNECTION_VECTORS = $null
    [object] $IS = $null
    [object] $CONNECTION_ALLREADY_CLOSED = $null
    [object] $METHOD_GET = $null
    [object] $METHOD_ADD = $null
    static [object] $instance = $null

    static SqlConnectionPool() {
        [SqlConnectionPool]::instance = [SqlConnectionPool]::new().jinit_SqlConnectionPool_0()
    }

    [void] initFields_SqlConnectionPool() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.stdUtil = [StdUtil]::getInstance_0()
        $this.connectionHashMap = $null
        $this.FIRST_NEW_CONNECTION_CREATED = 'First New Connection Created: '
        $this.FIRST = 'First '
        $this.NEW_CONNECTION_FOR = 'New Connection For '
        $this.CREATED = ' Created'
        $this.NUMBER_OF_SQL_CONNECTIONS_FOR = 'Number Of Sql Connections for: '
        $this.NUMBER_OF_SQL_CONNECTION_VECTORS = 'Number Of Sql Connection Vectors: '
        $this.IS = ' is '
        $this.CONNECTION_ALLREADY_CLOSED = 'Connection AllReady Closed'
        $this.METHOD_GET = 'get()'
        $this.METHOD_ADD = 'add()'
    }
    static [object] getInstance_0() {
        return [SqlConnectionPool]::instance
        return $null
    }
    [object] jinit_SqlConnectionPool_0() {
        $this.jinit_JObject_0()
        $this.initFields_SqlConnectionPool()
        return $this
    }
    [object] get_1($url) {
        if (([JR]::isNull($this.connectionHashMap))) {
            $this.connectionHashMap = $this.stdUtil.createHashMap_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGINGPOOL)) {
                $this.logUtil.putF_3(($this.FIRST_NEW_CONNECTION_CREATED + $url), $this, $this.METHOD_GET)
            }
            return [DriverManager]::getConnection_1($url)
        } else {
            $connectionVector = $this.connectionHashMap.get_1($url)
            if (([JR]::isNull($connectionVector))) {
                $connectionVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGINGPOOL)) {
                    $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
                    $stringBuffer.append_1($this.FIRST)
                    $stringBuffer.append_1($this.NEW_CONNECTION_FOR)
                    $stringBuffer.append_1($url)
                    $stringBuffer.append_1($this.CREATED)
                    $this.logUtil.putF_3($stringBuffer.toString_0(), $this, $this.METHOD_GET)
                }
                return [DriverManager]::getConnection_1($url)
            } elseif (($connectionVector.size_0() -eq 0)) {
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGINGPOOL)) {
                    $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1($this.NEW_CONNECTION_FOR).append_1($url).append_1($this.CREATED).toString_0(), $this, $this.METHOD_GET)
                }
                return [DriverManager]::getConnection_1($url)
            } else {
                $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
                $size = $connectionVector.size_0()
                $i = 0
                for (; ($i -lt $size); $i++) {
                    $sqlConnection = $connectionVector.get_1($i)
                    if ((-not $sqlConnection.isClosed_0())) {
                        $connectionVector.remove_1($sqlConnection)
                        $this.connectionHashMap.put_2($url, $connectionVector)
                        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGINGPOOL)) {
                            $stringBuffer.delete_2(0, $stringBuffer.length_0())
                            $stringBuffer.append_1($this.NUMBER_OF_SQL_CONNECTIONS_FOR)
                            $stringBuffer.append_1($url)
                            $stringBuffer.append_1($this.IS)
                            $stringBuffer.appendint_1($connectionVector.size_0())
                            $this.logUtil.putF_3(($this.NUMBER_OF_SQL_CONNECTION_VECTORS + [JR]::str($this.connectionHashMap.size_0())), $this, $this.METHOD_GET)
                            $this.logUtil.putF_3($stringBuffer.toString_0(), $this, $this.METHOD_GET)
                        }
                        return $sqlConnection
                    }
                }
            }
        }
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGINGPOOL)) {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1($this.NEW_CONNECTION_FOR)
            $stringBuffer.append_1($url)
            $stringBuffer.append_1($this.CREATED)
            $this.logUtil.putF_3($stringBuffer.toString_0(), $this, $this.METHOD_GET)
        }
        return [DriverManager]::getConnection_1($url)
        return $null
    }
    [void] add_2($url, $sqlConnection) {
        if ((-not $sqlConnection.isClosed_0())) {
            $connectionVector = $null
            if (([JR]::isNull($this.connectionHashMap))) {
                $this.connectionHashMap = $this.stdUtil.createHashMap_0()
                $connectionVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
                $connectionVector.add_1($sqlConnection)
            } else {
                $connectionVector = $this.connectionHashMap.get_1($url)
                if (([JR]::isNull($connectionVector))) {
                    $connectionVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
                }
                $connectionVector.add_1($sqlConnection)
                $this.connectionHashMap.put_2($url, $connectionVector)
            }
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGINGPOOL)) {
                $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
                $stringBuffer.append_1($this.NUMBER_OF_SQL_CONNECTIONS_FOR)
                $stringBuffer.append_1($url)
                $stringBuffer.append_1($this.IS)
                $stringBuffer.appendint_1($connectionVector.size_0())
                $this.logUtil.putF_3(($this.NUMBER_OF_SQL_CONNECTION_VECTORS + [JR]::str($this.connectionHashMap.size_0())), $this, $this.METHOD_ADD)
                $this.logUtil.putF_3($stringBuffer.toString_0(), $this, $this.METHOD_ADD)
            }
        }
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGINGPOOL)) {
            $this.logUtil.putF_3($this.CONNECTION_ALLREADY_CLOSED, $this, $this.METHOD_ADD)
        }
    }
}


