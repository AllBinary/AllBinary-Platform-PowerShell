# Generated Code Do Not Modify
# package org.allbinary.data.tables.workflow

class WorkFlowEntity : AbSqlBean {
    static [string] $jinterfaces = ' WorkFlowEntityInterface '
    [object] $logUtil = $null
    [object] $abeClientInformation = $null
    [object] $tableName = $null
    [object] $METHOD_GET = $null
    [object] $METHOD_UPDATE = $null

    [void] initFields_WorkFlowEntity() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.abeClientInformation = [ServiceClientInformationInterfaceFactory]::getInstance_0()
        $this.tableName = 'workflows'
        $this.METHOD_GET = 'get()'
        $this.METHOD_UPDATE = 'update'
    }
    [object] jinit_WorkFlowEntity_0() {
        $this.jinit_AbSqlBean_1([UserDbInitInfo]::new().jinit_UserDbInitInfo_0())
        $this.initFields_WorkFlowEntity()
        $this.setTableName_1($this.tableName)
        return $this
    }
    [void] insert_1($values) {
        try {
            ([AbSqlBean]$this).insert_1($values)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.putF_3($this.commonStrings.SUCCESS, $this, $this.INSERT)
            }
        } catch {
            $jcaughtN73967 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN73967, [Exception])) {
                $e = $jcaughtN73967
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, $this.INSERT, $e)
            }
            } else {
                throw $jcaughtN73967
            }
        }
    }
    [void] delete_2($name, $storeName) {
        try {
            $keysAndValues = [StdUtil]::getInstance_0().createHashMap_0()
            $keysAndValues.put_2([WorkFlowData]::getInstance_0().NAME, $name)
            $keysAndValues.put_2([StoreFrontData]::getInstance_0().NAME, $storeName)
            ([AbSqlBean]$this).deleteWhere_1($keysAndValues)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.putF_3($this.commonStrings.SUCCESS, $this, $this.commonStrings.delete)
            }
        } catch {
            $jcaughtN74331 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN74331, [Exception])) {
                $e = $jcaughtN74331
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, $this.commonStrings.delete, $e)
            }
            } else {
                throw $jcaughtN74331
            }
        }
    }
    [object] get_2($name, $storeName) {
        try {
            $keysAndValues = [StdUtil]::getInstance_0().createHashMap_0()
            $keysAndValues.put_2([WorkFlowData]::getInstance_0().NAME, $name)
            $keysAndValues.put_2([StoreFrontData]::getInstance_0().NAME, $storeName)
            $hashMap = ([AbSqlBean]$this).getRow_1($keysAndValues)
            return [DbWorkFlowFactory]::getInstance_0().getInstance_2($this.abeClientInformation, $hashMap)
        } catch {
            $jcaughtN74909 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN74909, [LicensingException])) {
                $e = $jcaughtN74909
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, $this.METHOD_GET, $e)
            }
            throw [JR]::throwable($e)
            } elseif ([JR]::instanceOf($jcaughtN74909, [Exception])) {
                $e = $jcaughtN74909
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, $this.METHOD_GET, $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN74909
            }
        }
        return $null
    }
    [object] get_1($storeName) {
        try {
            $workFlowsVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
            $keysAndValues = [StdUtil]::getInstance_0().createHashMap_0()
            $keysAndValues.put_2([StoreFrontData]::getInstance_0().NAME, $storeName)
            $hashMapVector = ([AbSqlBean]$this).getRows_1($keysAndValues)
            $size = $hashMapVector.size_0()
            $i = 0
            for (; ($i -lt $size); $i++) {
                $workFlowHashMap = $hashMapVector.get_1($i)
                if ((-not [JR]::isNull($workFlowHashMap))) {
                    $workFlowsVector.add_1([DbWorkFlowFactory]::getInstance_0().getInstance_2($this.abeClientInformation, $workFlowHashMap))
                }
            }
            return $workFlowsVector
        } catch {
            $jcaughtN75641 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN75641, [Exception])) {
                $e = $jcaughtN75641
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, $this.METHOD_GET, $e)
            }
            return $null
            } else {
                throw $jcaughtN75641
            }
        }
        return $null
    }
    [void] update_1($updatedValues) {
        try {
            $wherekeysAndValues = [StdUtil]::getInstance_0().createHashMap_0()
            $wherekeysAndValues.put_2([WorkFlowData]::getInstance_0().NAME, $updatedValues.get_1([WorkFlowData]::getInstance_0().NAME))
            $wherekeysAndValues.put_2([StoreFrontData]::getInstance_0().NAME, $updatedValues.get_1([StoreFrontData]::getInstance_0().NAME))
            ([AbSqlBean]$this).updateWhere_2($wherekeysAndValues, $updatedValues)
        } catch {
            $jcaughtN76347 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN76347, [Exception])) {
                $e = $jcaughtN76347
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, $this.METHOD_UPDATE, $e)
            }
            } else {
                throw $jcaughtN76347
            }
        }
    }
    [object] createTableStatement_0() {
        $workFlowData = [WorkFlowData]::getInstance_0()
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($this.sqlStrings.CREATE_TABLE).append_1($this.tableName).append_1($this.sqlStrings.START).append_1($workFlowData.NAME).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1([StoreFrontData]::getInstance_0().NAME).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1([DynamicObjectData]::NAME).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1($workFlowData.DATA).append_1($this.sqlTypeStrings.BLOB_NOT_NULL).append_1([EntryData]::getInstance_0().TIMECREATED).append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1([EntryData]::getInstance_0().LASTMODIFIED).append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1($this.sqlStrings.PRIMARY_KEY).append_1($workFlowData.NAME).append_1($this.sqlStrings.END)
        return $stringBuffer.toString_0()
        return $null
    }
    [object] createTable_0() {
        return ([AbSqlBean]$this).createTable_1($this.createTableStatement_0())
        return $null
    }
    [object] dropTable_0() {
        return ([AbSqlBean]$this).dropTable_0()
        return $null
    }
}


