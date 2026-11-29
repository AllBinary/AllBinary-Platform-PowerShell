# Generated Code Do Not Modify
# package org.allbinary.business.init

class InitInfoEntity : InitSql {
    [object] $NAME = $null
    [object] $NOTHING = $null
    [object] $tableName = $null
    [object] $tableData = $null
    [object] $NOT_IN_DB = $null
    [object] $METHOD_GET = $null
    [object] $METHOD_IS = $null
    [object] $METHOD_ADD = $null
    [object] $CREATED_SUCCESS = $null
    [object] $FAILED_TO_CREATE = $null

    [void] initFields_InitInfoEntity() {
        $this.NAME = 'InitInfoEntity'
        $this.NOTHING = 'NOTHING'
        $this.tableName = 'initdata'
        $this.NOT_IN_DB = 'Not In DB'
        $this.METHOD_GET = 'get()'
        $this.METHOD_IS = 'is()'
        $this.METHOD_ADD = 'add()'
        $this.CREATED_SUCCESS = ' Created Successfully'
        $this.FAILED_TO_CREATE = 'Failed to create '
    }
    [object] jinit_InitInfoEntity_0() {
        $this.jinit_InitSql_1([UserDbInitInfo]::new().jinit_UserDbInitInfo_0())
        $this.initFields_InitInfoEntity()
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($this.sqlStrings.CREATE_TABLE)
        $stringBuffer.append_1($this.tableName)
        $stringBuffer.append_1($this.sqlStrings.START)
        $stringBuffer.append_1($this.NOTHING)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1([InitInfo]::getInstance_0().TESTING_7)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1([InitInfo]::getInstance_0().TESTHTMLPATH_12)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1([InitInfo]::getInstance_0().MAINPATH_8)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1($this.sqlStrings.PRIMARY_KEY)
        $stringBuffer.append_1($this.NOTHING)
        $stringBuffer.append_1($this.sqlStrings.END)
        $this.tableData = $stringBuffer.toString_0()
        $this.setTable_1($this.tableName)
        return $this
    }
    [object] get_0() {
        try {
            $keyAndValue = [StdUtil]::getInstance_0().createHashMap_0()
            $keyAndValue.put_2($this.NOTHING, $this.NOTHING)
            $hashMap = $this.getRow_1($keyAndValue)
            if ((-not [JR]::isNull($hashMap))) {
                [InitInfo]::getInstance_0().set_1($hashMap)
                return $true
            } else {
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().PRELOADER)) {
                    [PreLogUtil]::put_3($this.NOT_IN_DB, $this.NAME, $this.METHOD_GET)
                }
                return $false
            }
        } catch {
            $jcaughtN72936 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72936, [Exception])) {
                $e = $jcaughtN72936
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().PRELOADERERROR)) {
                [PreLogUtil]::putOE_4($this.commonStrings.EXCEPTION, $this.NAME, $this.METHOD_GET, $e)
            }
            return $false
            } else {
                throw $jcaughtN72936
            }
        }
        return $null
    }
    [object] is_0() {
        try {
            $keyAndValue = [StdUtil]::getInstance_0().createHashMap_0()
            $keyAndValue.put_2($this.NOTHING, $this.NOTHING)
            $hashMap = $this.getRow_1($keyAndValue)
            if ((-not [JR]::isNull($hashMap))) {
                return $true
            } else {
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().PRELOADER)) {
                    [PreLogUtil]::put_3($this.NOT_IN_DB, $this.NAME, $this.METHOD_IS)
                }
                return $false
            }
        } catch {
            $jcaughtN73492 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN73492, [Exception])) {
                $e = $jcaughtN73492
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().PRELOADERERROR)) {
                [PreLogUtil]::putOE_4($this.commonStrings.EXCEPTION, $this.NAME, $this.METHOD_IS, $e)
            }
            return $false
            } else {
                throw $jcaughtN73492
            }
        }
        return $null
    }
    [void] update_0() {
        $this.updateWhere_3($this.NOTHING, $this.NOTHING, [InitInfo]::getInstance_0().toHashMap_0())
    }
    [void] add_0() {
        try {
            $values = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
            $values.add_1($this.NOTHING)
            $values.add_1([InitInfo]::getInstance_0().getTesting_0())
            $values.add_1([InitInfo]::getInstance_0().getTestHtmlPath_0())
            $values.add_1([InitInfo]::getInstance_0().getMainPath_0())
            $this.insert_1($values)
        } catch {
            $jcaughtN74092 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN74092, [Exception])) {
                $e = $jcaughtN74092
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().PRELOADERERROR)) {
                [PreLogUtil]::putOE_4($this.commonStrings.EXCEPTION, $this.NAME, $this.METHOD_ADD, $e)
            }
            } else {
                throw $jcaughtN74092
            }
        }
    }
    [object] createTable_0() {
        if (([InitSql]$this).createTable_1($this.tableData)) {
            return ($this.tableName + $this.CREATED_SUCCESS)
        } else {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1($this.FAILED_TO_CREATE)
            $stringBuffer.append_1($this.tableData)
            $stringBuffer.append_1([AbPathData]::getInstance_0().EXTENSION_SEP)
            return $stringBuffer.toString_0()
        }
        return $null
    }
}


