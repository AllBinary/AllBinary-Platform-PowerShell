# Generated Code Do Not Modify
# package org.allbinary.data.tables.transform.info

class TransformInfoEntity : AbSqlBean {
    static [string] $jinterfaces = ' TransformInfoEntityInterface '
    [object] $logUtil = $null
    [object] $tableName = $null
    [object] $abeClientInformation = $null
    [object] $transformInfoFactoryInterface = $null
    [object] $transformInfoObjectConfigAndManipulatorFactoryInterface = $null
    [object] $transformInfoObjectConfigGeneratorFactoryInterface = $null

    [void] initFields_TransformInfoEntity() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.tableName = 'transforminfo'
        $this.abeClientInformation = [ServiceClientInformationInterfaceFactory]::getInstance_0()
    }
    [object] jinit_TransformInfoEntity_3($transformInfoObjectConfigGeneratorFactoryInterface_l, $transformInfoObjectConfigAndManipulatorFactoryInterface_l, $transformInfoFactoryInterface_l) {
        $this.jinit_AbSqlBean_1([UserDbInitInfo]::new().jinit_UserDbInitInfo_0())
        $this.initFields_TransformInfoEntity()
        $this.setTableName_1($this.tableName)
        $this.transformInfoObjectConfigGeneratorFactoryInterface = $transformInfoObjectConfigGeneratorFactoryInterface_l
        $this.transformInfoObjectConfigAndManipulatorFactoryInterface = $transformInfoObjectConfigAndManipulatorFactoryInterface_l
        $this.transformInfoFactoryInterface = $transformInfoFactoryInterface_l
        return $this
    }
    [void] insert_1($values) {
        try {
            ([AbSqlBean]$this).insert_1($values)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.putF_3($this.commonStrings.SUCCESS, $this, $this.INSERT)
            }
        } catch {
            $jcaughtN75015 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN75015, [Exception])) {
                $e = $jcaughtN75015
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, $this.INSERT, $e)
            }
            } else {
                throw $jcaughtN75015
            }
        }
    }
    [void] delete_1($value) {
        try {
            ([AbSqlBean]$this).deleteWhere_2([TransformInfoData]::getInstance_0().NAME, $value)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.putF_3($this.commonStrings.SUCCESS, $this, $this.commonStrings.delete)
            }
        } catch {
            $jcaughtN75372 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN75372, [Exception])) {
                $e = $jcaughtN75372
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, $this.commonStrings.delete, $e)
            }
            } else {
                throw $jcaughtN75372
            }
        }
    }
    [object] get_3($name, $propertiesHashMap, $pageContext) {
        $transformInfoData = [TransformInfoData]::getInstance_0()
        $keysAndValues = [StdUtil]::getInstance_0().createHashMap_0()
        $keysAndValues.put_2($transformInfoData.NAME, $name)
        $hashMap = ([AbSqlBean]$this).getRow_1($keysAndValues)
        if ((-not [JR]::isNull($hashMap))) {
            $anyType = $hashMap.get_1($transformInfoData.OBJECTCONFIG)
            if ((-not [JR]::isNull($anyType))) {
                $string = $anyType
                $hashMap.put_2($transformInfoData.OBJECTCONFIG, [JString]::newString_1([Encoder]::decode_1($string)))
            }
            $objectData = $hashMap.get_1($transformInfoData.DATA)
            if ((-not [JR]::isNull($objectData))) {
                $string = $objectData
                $hashMap.put_2($transformInfoData.DATA, [JString]::newString_1([Encoder]::decode_1($string)))
            }
            return $this.transformInfoFactoryInterface.getInstance_3($hashMap, $propertiesHashMap, $pageContext)
        } else {
            return $null
        }
        return $null
    }
    [object] getObjectConfigs_1($storeName) {
        $objectConfigVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $objectConfigColumnVector = $this.getColumnWhere_3([TransformInfoData]::getInstance_0().OBJECTCONFIG, [StoreFrontData]::getInstance_0().NAME, $storeName)
        $size = $objectConfigColumnVector.size_0()
        $i = 0
        for (; ($i -lt $size); $i++) {
            $objectConfigString = $objectConfigColumnVector.get_1($i)
            $objectConfigString = [JString]::newString_1([Encoder]::decode_1($objectConfigString))
            $objectConfigVector.add_1($this.transformInfoObjectConfigAndManipulatorFactoryInterface.getInstance_3($this.abeClientInformation, $this, [DomDocumentHelper]::create_1($objectConfigString)))
        }
        return $objectConfigVector
        return $null
    }
    [object] getNames_1($storeName) {
        $viewNameVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $columnVector = $this.getColumnWhere_3([TransformInfoData]::getInstance_0().NAME, [StoreFrontData]::getInstance_0().NAME, $storeName)
        $size = $columnVector.size_0()
        $i = 0
        for (; ($i -lt $size); $i++) {
            $viewNameString = $columnVector.get_1($i)
            $viewNameVector.add_1($viewNameString)
        }
        return $viewNameVector
        return $null
    }
    [object] createTableStatement_0() {
        $transformInfoData = [TransformInfoData]::getInstance_0()
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($this.sqlStrings.CREATE_TABLE)
        $stringBuffer.append_1($this.tableName)
        $stringBuffer.append_1($this.sqlStrings.START)
        $stringBuffer.append_1($transformInfoData.NAME)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1([StoreFrontData]::getInstance_0().NAME)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1($transformInfoData.OBJECTFILENAME)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1($transformInfoData.OBJECT)
        $stringBuffer.append_1($this.sqlTypeStrings.BLOB_NOT_NULL)
        $stringBuffer.append_1($transformInfoData.OBJECTCONFIGFILENAME)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1($transformInfoData.OBJECTCONFIG)
        $stringBuffer.append_1($this.sqlTypeStrings.BLOB_NOT_NULL)
        $stringBuffer.append_1($transformInfoData.TEMPLATEFILENAME)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1($transformInfoData.TEMPLATE)
        $stringBuffer.append_1($this.sqlTypeStrings.BLOB_NOT_NULL)
        $stringBuffer.append_1($transformInfoData.DATAFILENAME)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        $stringBuffer.append_1($transformInfoData.DATA)
        $stringBuffer.append_1($this.sqlTypeStrings.BLOB_NOT_NULL)
        $stringBuffer.append_1([EntryData]::getInstance_0().LASTMODIFIED)
        $stringBuffer.append_1([EntryData]::getInstance_0().TIMECREATED)
        $stringBuffer.append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        $stringBuffer.append_1($this.sqlStrings.PRIMARY_KEY)
        $stringBuffer.append_1($transformInfoData.NAME)
        $stringBuffer.append_1($this.sqlStrings.END)
        return $stringBuffer.toString_0()
        return $null
    }
    [object] createTable_0() {
        return ([AbSqlBean]$this).createTable_1($this.createTableStatement_0())
        return $null
    }
    [void] update_1($updatedValues) {
        ([AbSqlBean]$this).updateWhere_3([TransformInfoData]::getInstance_0().NAME, $updatedValues.get_1([TransformInfoData]::getInstance_0().NAME), $updatedValues)
    }
    [object] dropTable_0() {
        return ([AbSqlBean]$this).dropTable_0()
        return $null
    }
}


