# Generated Code Do Not Modify
# package org.allbinary.data.tables.context.module.storefronts

class StoreFrontsEntity : AbSqlBean {
    static [string] $jinterfaces = ' StoreFrontsEntityInterface '
    [object] $logUtil = $null
    [object] $tableName = $null

    [void] initFields_StoreFrontsEntity() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.tableName = 'storefronts'
    }
    [object] jinit_StoreFrontsEntity_0() {
        $this.jinit_AbSqlBean_1([UserDbInitInfo]::new().jinit_UserDbInitInfo_0())
        $this.initFields_StoreFrontsEntity()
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
            $jcaughtN74301 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN74301, [Exception])) {
                $e = $jcaughtN74301
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, $this.INSERT, $e)
            }
            } else {
                throw $jcaughtN74301
            }
        }
    }
    [void] delete_1($value) {
        try {
            ([AbSqlBean]$this).deleteWhere_2([StoreFrontData]::getInstance_0().NAME, $value)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.putF_3($this.commonStrings.SUCCESS, $this, $this.commonStrings.delete)
            }
        } catch {
            $jcaughtN74658 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN74658, [Exception])) {
                $e = $jcaughtN74658
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, $this.commonStrings.delete, $e)
            }
            } else {
                throw $jcaughtN74658
            }
        }
    }
    [object] getStoreFrontInterface_1($name) {
        $keysAndValues = [StdUtil]::getInstance_0().createHashMap_0()
        $keysAndValues.put_2([StoreFrontData]::getInstance_0().NAME, $name)
        $storeHashMap = ([AbSqlBean]$this).getRow_1($keysAndValues)
        if ((-not [JR]::isNull($storeHashMap))) {
            return [StoreFront]::new().jinit_StoreFront_1($storeHashMap)
        } else {
            return [StoreFront]::new().jinit_StoreFront_0()
        }
        return $null
    }
    [object] getStoreFrontNames_0() {
        $storeFrontNames = ([AbSqlBean]$this).getColumn_1([StoreFrontData]::getInstance_0().NAME)
        return $storeFrontNames
        return $null
    }
    [void] update_1($updatedValues) {
        ([AbSqlBean]$this).updateWhere_3([StoreFrontData]::getInstance_0().NAME, $updatedValues.get_1([StoreFrontData]::getInstance_0().NAME), $updatedValues)
    }
    [object] createTableStatement_0() {
        $storeFrontData = [StoreFrontData]::getInstance_0()
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($this.sqlStrings.CREATE_TABLE)
        $stringBuffer.append_1($this.tableName)
        $stringBuffer.append_1($this.sqlStrings.START)
        $stringBuffer.append_1($storeFrontData.NAME)
        $stringBuffer.append_1($this.sqlTypeStrings.SIXTY_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1($storeFrontData.HOMEHOSTNAME)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1($storeFrontData.HOMEHOSTNAMEPATH)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1($storeFrontData.HOSTNAME)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1($storeFrontData.HOSTNAMEPATH)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1($storeFrontData.TESTHOMEHOSTNAME)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1($storeFrontData.TESTHOMEHOSTNAMEPATH)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1($storeFrontData.TESTHOSTNAME)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1($storeFrontData.TESTHOSTNAMEPATH)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1($storeFrontData.IMAGEPATH)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1($storeFrontData.STATICPATH)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1($storeFrontData.CATEGORYPATH)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1($storeFrontData.INVENTORYCONTROL)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1($storeFrontData.CONFIGURATION)
        $stringBuffer.append_1($this.sqlTypeStrings.BLOB_NOT_NULL)
        $stringBuffer.append_1($storeFrontData.SUBSTORES)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1($storeFrontData.TAGLOCATION)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1($storeFrontData.PACKAGELOCATION)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1($storeFrontData.FTP)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1($storeFrontData.FTPPATH)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1($storeFrontData.FTPUSERNAME)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1($storeFrontData.FTPPASSWORD)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1($storeFrontData.TESTFTP)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1($storeFrontData.TESTFTPPATH)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1($storeFrontData.TESTFTPUSERNAME)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1($storeFrontData.TESTFTPPASSWORD)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1([EntryData]::getInstance_0().TIMECREATED)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        $stringBuffer.append_1([EntryData]::getInstance_0().getInstance_0().LASTMODIFIED)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        $stringBuffer.append_1($this.sqlStrings.PRIMARY_KEY)
        $stringBuffer.append_1($storeFrontData.NAME)
        $stringBuffer.append_1($this.sqlStrings.END)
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


