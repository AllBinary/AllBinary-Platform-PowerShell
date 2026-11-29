# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info

class TransformInfo : JObject {
    static [string] $jinterfaces = ' TransformInfoInterface '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $abeClientInformation = $null
    [object] $isChild = $false
    [object] $name = $null
    [object] $storeName = $null
    [object] $objectFileName = $null
    [object] $anyType = $null
    [object] $objectConfigFileName = $null
    [object] $objectConfigInterface = $null
    [object] $template = $null
    [object] $templateFileName = $null
    [object] $dataFileName = $null
    [object] $data = $null

    [void] initFields_TransformInfo() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.abeClientInformation = [ServiceClientInformationInterfaceFactory]::getInstance_0()
        $this.isChild = $false
        $this.data = [StringUtil]::getInstance_0().EMPTY_STRING
    }
    [object] jinit_TransformInfo_0() {
        $this.jinit_JObject_0()
        $this.initFields_TransformInfo()
        return $this
    }
    [object] jinit_TransformInfo_1($name_l) {
        $this.jinit_JObject_0()
        $this.initFields_TransformInfo()
        $this.setName_1($name_l)
        return $this
    }
    [object] jinit_TransformInfo_5($name_l, $objectFileName_l, $objectConfigFileName_l, $templateFileName_l, $dataFileName_l) {
        $this.jinit_JObject_0()
        $this.initFields_TransformInfo()
        $this.setName_1($name_l)
        $this.setObjectFile_1($objectFileName_l)
        $this.setObjectConfigFile_1($objectConfigFileName_l)
        $this.setTemplateFile_1($templateFileName_l)
        $this.setDataFile_1($dataFileName_l)
        return $this
    }
    [void] override_1($hashMap) {
        $transformInfoData = [TransformInfoData]::getInstance_0()
        $stringValidationUtil = [StringValidationUtil]::getInstance_0()
        $aName = $hashMap.get_1($transformInfoData.NAME)
        if ((-not $stringValidationUtil.isEmpty_1($aName))) {
            $this.name = $aName
        }
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1('TransformInfo properties overridden for: ')
            $stringBuffer.append_1($this.getName_0())
            $stringBuffer.append_1("`n properties: ")
            $stringBuffer.append_1($hashMap.toString_0())
            $this.logUtil.putF_3($stringBuffer.toString_0(), $this, 'override(HashMap hashMap)')
        }
        $aStoreName = $hashMap.get_1([StoreFrontData]::getInstance_0().NAME)
        if ((-not $stringValidationUtil.isEmpty_1($aStoreName))) {
            $this.storeName = $aStoreName
        }
        $aObjectFileName = $hashMap.get_1($transformInfoData.OBJECTFILENAME)
        if ((-not $stringValidationUtil.isEmpty_1($aObjectFileName))) {
            $this.objectFileName = $aObjectFileName
        }
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1([URLGLOBALS]::getMainPath_0())
        $stringBuffer.append_1([FREEBLISKET_PATH_GLOBALS]::getInstance_0().XSLPATH)
        $stringBuffer.append_1($this.storeName)
        $stringBuffer.append_1([AbPathData]::getInstance_0().SEPARATOR)
        $fileAbPath = [AbPath]::new().jinit_AbPath_2($stringBuffer.toString_0(), [StringUtil]::getInstance_0().EMPTY_STRING)
        $aObject = $hashMap.get_1($transformInfoData.OBJECT)
        if ((-not $stringValidationUtil.isEmpty_1($aObject))) {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                $this.logUtil.putF_3(('TransformInfo override view Object for: ' + $this.getName_0()), $this, 'override(HashMap hashMap)')
            }
            $fileDataString = [CryptFileReader]::new().jinit_CryptFileReader_2([TransformInfoObjectData]::getInstance_0().UNCRYPTED_EXTENSION, [TransformInfoObjectData]::getInstance_0().ENCRYPTED_EXTENSION).get_1([AbPath]::new().jinit_AbPath_2($fileAbPath.toString_0(), $aObject))
            if ((-not [JR]::isNull($fileDataString))) {
                $this.anyType = $fileDataString
            }
        }
        if ((-not $stringValidationUtil.isEmpty_1($hashMap.get_1($transformInfoData.OBJECTCONFIG)))) {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                $this.logUtil.putF_3(('TransformInfo override ObjectConfig for: ' + $this.getName_0()), $this, 'override(HashMap hashMap)')
            }
            $this.setObjectConfig_1($hashMap.get_1($transformInfoData.OBJECTCONFIG))
        }
        $objectConfigFileName_l = $hashMap.get_1($transformInfoData.OBJECTCONFIGFILENAME)
        if ((-not $stringValidationUtil.isEmpty_1($objectConfigFileName_l))) {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                $this.logUtil.putF_3(('TransformInfo override ObjectConfig File for: ' + $this.getName_0()), $this, 'override(HashMap hashMap)')
            }
            $this.setObjectConfigFile_1($objectConfigFileName_l)
        }
        $type = $hashMap.get_1([OutputTypeData]::getInstance_0().NAME)
        if ((-not $stringValidationUtil.isEmpty_1($type))) {
            if (([JR]::isNull($this.getObjectConfigInterface_0()))) {
                $this.setObjectConfigInterface_1([TransformInfoObjectConfig]::new().jinit_TransformInfoObjectConfig_1($this))
            }
            $this.getObjectConfigInterface_0().setOutputTypeName_1($type)
        }
        $aTemplateFileName = $hashMap.get_1($transformInfoData.TEMPLATEFILENAME)
        if ((-not $stringValidationUtil.isEmpty_1($aTemplateFileName))) {
            $this.templateFileName = $aTemplateFileName
        }
        $aTemplate = $hashMap.get_1($transformInfoData.TEMPLATE)
        if ((-not $stringValidationUtil.isEmpty_1($aTemplate))) {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                $this.logUtil.putF_3(('TransformInfo override Template for: ' + $this.getName_0()), $this, 'override(HashMap hashMap)')
            }
            $fileDataString = [CryptFileReader]::new().jinit_CryptFileReader_2([TransformInfoTemplateData]::getInstance_0().UNCRYPTED_EXTENSION, [TransformInfoTemplateData]::getInstance_0().ENCRYPTED_EXTENSION).get_1([AbPath]::new().jinit_AbPath_2($fileAbPath.toString_0(), $aTemplate))
            if ((-not $stringValidationUtil.isEmpty_1($fileDataString))) {
                $this.template = $fileDataString
            }
        }
        $aDataFileName = $hashMap.get_1($transformInfoData.DATAFILENAME)
        if ((-not $stringValidationUtil.isEmpty_1($aDataFileName))) {
            $this.dataFileName = $aDataFileName
        }
        $aData = $hashMap.get_1($transformInfoData.DATA)
        if ((-not $stringValidationUtil.isEmpty_1($aData))) {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                $this.logUtil.putF_3(('TransformInfo override Data for: ' + $this.getName_0()), $this, 'override(HashMap hashMap)')
            }
            $fileDataString = [CryptFileReader]::new().jinit_CryptFileReader_2([TransformInfoDataData]::getInstance_0().UNCRYPTED_EXTENSION, [TransformInfoDataData]::getInstance_0().ENCRYPTED_EXTENSION).get_1([AbPath]::new().jinit_AbPath_2($fileAbPath.toString_0(), $aData))
            if ((-not $stringValidationUtil.isEmpty_1($fileDataString))) {
                $this.data = $fileDataString
            }
        }
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1('Name: ')
            $stringBuffer.append_1($aName)
            $stringBuffer.append_1("`nTemp Object File: ")
            $stringBuffer.append_1($aObject)
            $stringBuffer.append_1("`nTemp Object Config File: ")
            $stringBuffer.append_1($this.getObjectConfigFilePath_0().toString_0())
            $stringBuffer.append_1("`nTemp Template File: ")
            $stringBuffer.append_1($aTemplate)
            $stringBuffer.append_1("`nTemp Data File: ")
            $stringBuffer.append_1($aData)
            $stringBuffer.append_1("`nStore Name: ")
            $stringBuffer.append_1($aStoreName)
            $stringBuffer.append_1("`nObjectFile: ")
            $stringBuffer.append_1($this.getObjectFile_0())
            $stringBuffer.append_1('->TransformInfo')
            $this.logUtil.putF_3($stringBuffer.toString_0(), $this, 'TransformInfoInterface(HashMap)')
        }
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORY)) {
            $this.logUtil.putF_3($this.log_0(), $this, 'override')
        }
    }
    [object] log_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1('Name: ')
        $stringBuffer.append_1($this.name)
        $stringBuffer.append_1("`nObject File: ")
        $stringBuffer.append_1($this.objectFileName)
        $stringBuffer.append_1("`nObject Config File Path: ")
        $stringBuffer.append_1($this.getObjectConfigFile_0())
        $stringBuffer.append_1("`nTemplate File: ")
        $stringBuffer.append_1($this.templateFileName)
        $stringBuffer.append_1("`nData File: ")
        $stringBuffer.append_1($this.dataFileName)
        $stringBuffer.append_1("`nStore Name: ")
        $stringBuffer.append_1($this.storeName)
        $stringBuffer.append_1([CommonSeps]::getInstance_0().NEW_LINE)
        $stringBuffer.append_1($this.getObjectFile_0())
        $stringBuffer.append_1('->TransformInfo')
        $stringBuffer.append_1('TransformInfoInterface(HashMap)')
        return $stringBuffer.toString_0()
        return $null
    }
    [void] setName_1($value) {
        $this.name = $value
    }
    [void] setStoreName_1($value) {
        $this.storeName = $value
    }
    [object] getStoreName_0() {
        return $this.storeName
        return $null
    }
    [void] setObject_1($anyType_l) {
        $this.anyType = $anyType_l
    }
    [void] setObjectFile_1($value) {
        $this.objectFileName = $value
    }
    [void] setTemplate_1($value) {
        $this.template = $value
    }
    [void] setTemplateFile_1($value) {
        $this.templateFileName = $value
    }
    [void] setObjectConfigFileName_1($value) {
        $this.objectConfigFileName = $value
    }
    [void] setObjectConfigFile_1($value) {
        $this.objectConfigFileName = $value
        $this.setObjectConfigInterface_1([TransformInfoObjectConfigAndManipulatorFactory]::getInstance_0().getInstance_3($this.abeClientInformation, $this, $this.getObjectConfigFilePath_0()))
    }
    [void] setObjectConfig_1($value) {
        $document = [DomDocumentHelper]::create_1($value)
        $this.setObjectConfigInterface_1([TransformInfoObjectConfigAndManipulatorFactory]::getInstance_0().getInstance_3($this.abeClientInformation, $this, $document))
    }
    [void] setDataFile_1($value) {
        $this.dataFileName = $value
    }
    [void] setData_1($value) {
        $this.data = $value
    }
    [object] getName_0() {
        return $this.name
        return $null
    }
    [object] getObject_0() {
        return $this.anyType
        return $null
    }
    [object] getObjectFile_0() {
        return $this.objectFileName
        return $null
    }
    [object] getTemplate_0() {
        return $this.template
        return $null
    }
    [object] getTemplateFile_0() {
        return $this.templateFileName
        return $null
    }
    [object] getTemplateFilePath_0() {
        return [AbFilePath]::new().jinit_AbFilePath_1($this.getTemplateFile_0())
        return $null
    }
    [object] getObjectConfigFilePath_0() {
        return [AbFilePath]::new().jinit_AbFilePath_1($this.getObjectConfigFile_0())
        return $null
    }
    [object] getDataFilePath_0() {
        return [AbFilePath]::new().jinit_AbFilePath_1($this.getDataFile_0())
        return $null
    }
    [object] getObjectConfigFile_0() {
        return $this.objectConfigFileName
        return $null
    }
    [object] getData_0() {
        $stringValidationUtil = [StringValidationUtil]::getInstance_0()
        $dataFileString = $this.getDataFile_0()
        if ((-not $stringValidationUtil.isEmpty_1($dataFileString))) {
            try {
                $fileData = [CryptFileReader]::new().jinit_CryptFileReader_2([TransformInfoDataData]::getInstance_0().UNCRYPTED_EXTENSION, [TransformInfoDataData]::getInstance_0().ENCRYPTED_EXTENSION).get_1($this.getDataFilePath_0())
                if ((-not $stringValidationUtil.isEmpty_1($this.data))) {
                    if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                        $this.logUtil.putF_3(('Data File overriding existing data: ' + [JR]::str($this.getDataFilePath_0())), $this, 'getData()')
                    }
                }
                $this.data = $fileData
            } catch {
                $jcaughtN81568 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN81568, [Exception])) {
                    $e = $jcaughtN81568
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                    $this.logUtil.put_4(('Could Not Load Data from: ' + [JR]::str($this.getDataFile_0())), $this, 'getData()', $e)
                }
                } else {
                    throw $jcaughtN81568
                }
            }
        }
        try {
            if ((-not $stringValidationUtil.isEmpty_1($this.data))) {
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                    $this.logUtil.putF_3(('Data: ' + [XmlDocumentHelper]::toString_1([DomDocumentHelper]::create_1($this.data))), $this, 'getData()')
                }
            } else {
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                    $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
                    $stringBuffer.append_1('Name: ')
                    $stringBuffer.append_1($this.name)
                    $stringBuffer.append_1("`nEmpty Data For: ")
                    $stringBuffer.append_1($dataFileString)
                    $stringBuffer.append_1("`nPath: ")
                    $stringBuffer.append_1($this.getDataFilePath_0().toFileSystemString_0())
                    if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                        $this.logUtil.putF_3($stringBuffer.toString_0(), $this, 'getData()')
                    }
                }
            }
        } catch {
            $jcaughtN82037 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN82037, [Exception])) {
                $e = $jcaughtN82037
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4(('Could Not Preview Data: ' + $this.data), $this, 'getData()', $e)
            }
            } else {
                throw $jcaughtN82037
            }
        }
        return $this.data
        return $null
    }
    [object] getDataDocument_0() {
        $localData = $this.getData_0()
        $stringValidationUtil = [StringValidationUtil]::getInstance_0()
        if ($stringValidationUtil.isEmpty_1($localData)) {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.putF_3('No Data So Creating New Document', $this, 'getDataDocument()')
            }
            return [DomDocumentHelper]::create_0()
        } else {
            $document = [DomDocumentHelper]::create_1($localData)
            return $document
        }
        return $null
    }
    [object] getDataFile_0() {
        return $this.dataFileName
        return $null
    }
    [object] toHashMap_0() {
        $transformInfoData = [TransformInfoData]::getInstance_0()
        $hashMap = [StdUtil]::getInstance_0().createHashMap_0()
        $hashMap.put_2($transformInfoData.NAME, $this.name)
        $hashMap.put_2([StoreFrontData]::getInstance_0().NAME, $this.storeName)
        $hashMap.put_2($transformInfoData.OBJECTFILENAME, $this.objectFileName)
        $hashMap.put_2($transformInfoData.OBJECT, $this.anyType)
        $hashMap.put_2($transformInfoData.OBJECTCONFIGFILENAME, $this.getObjectConfigFile_0())
        $hashMap.put_2($transformInfoData.OBJECTCONFIG, [Encoder]::encode_1($this.getObjectConfigInterface_0().toString_0().getBytes_0()))
        $hashMap.put_2($transformInfoData.TEMPLATEFILENAME, $this.templateFileName)
        $hashMap.put_2($transformInfoData.TEMPLATE, $this.template)
        $hashMap.put_2($transformInfoData.DATAFILENAME, $this.dataFileName)
        $hashMap.put_2($transformInfoData.DATA, [Encoder]::encode_1($this.data.getBytes_0()))
        $calendar = [Calendar]::getInstance_0()
        $time = [JString]::newString_1($calendar.getTimeInMillis_0().toString_0())
        $hashMap.put_2([EntryData]::getInstance_0().LASTMODIFIED, $time)
        return $hashMap
        return $null
    }
    [object] toVector_0() {
        $vector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $vector.add_1($this.name)
        $vector.add_1($this.storeName)
        $vector.add_1($this.objectFileName)
        $vector.add_1($this.anyType)
        $vector.add_1($this.getObjectConfigFile_0())
        $vector.add_1([Encoder]::encode_1($this.getObjectConfigInterface_0().toString_0().getBytes_0()))
        $vector.add_1($this.templateFileName)
        $vector.add_1($this.template)
        $vector.add_1($this.dataFileName)
        $vector.add_1([Encoder]::encode_1($this.data.getBytes_0()))
        $calendar = [Calendar]::getInstance_0()
        $time = [JString]::newString_1($calendar.getTimeInMillis_0().toString_0())
        $vector.add_1($time)
        $vector.add_1($time)
        return $vector
        return $null
    }
    [object] getKey_0() {
        return $this.getName_0()
        return $null
    }
    [void] setChild_0() {
        $this.isChild = $true
    }
    [object] isChild_0() {
        return $this.isChild
        return $null
    }
    [object] getObjectConfigInterface_0() {
        return $this.objectConfigInterface
        return $null
    }
    [void] setObjectConfigInterface_1($objectConfigInterface_l) {
        $this.objectConfigInterface = $objectConfigInterface_l
    }
}


