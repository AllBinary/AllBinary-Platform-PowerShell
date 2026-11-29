# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info

class TransformInfoHttp : TransformInfo {
    static [string] $jinterfaces = ' TransformInfoHttpInterface '
    [object] $logUtil = $null
    [object] $abContext = $null

    [void] initFields_TransformInfoHttp() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_TransformInfoHttp_3([object]$propertiesHashMap, [object]$pageContext, [bool]$crud) {
        $this.jinit_TransformInfo_0()
        $this.initFields_TransformInfoHttp()
        $this.abContext = [AbContext]::new().jinit_AbContext_2($propertiesHashMap, $pageContext)
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $this.logUtil.putF_3(('Properties HashMap: ' + $propertiesHashMap.toString_0()), $this, 'Constructor(HashMap, PageContext, boolean)')
        }
        $this.override_1($propertiesHashMap)
        return $this
    }
    [object] jinit_TransformInfoHttp_3([object]$request, [object]$propertiesHashMap, [object]$pageContext) {
        $this.jinit_TransformInfo_0()
        $this.initFields_TransformInfoHttp()
        $this.abContext = [AbContext]::new().jinit_AbContext_2($propertiesHashMap, $pageContext)
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $this.logUtil.putF_3(('Properties HashMap: ' + $propertiesHashMap.toString_0()), $this, 'Constructor(HttpServletRequest, HashMap, PageContext)')
        }
        $this.set_1([RequestParams]::new().jinit_RequestParams_1($request).toHashMap_0())
        $this.override_1($propertiesHashMap)
        return $this
    }
    [object] jinit_TransformInfoHttp_3([object]$databaseHashMap, [object]$propertiesHashMap, [object]$pageContext) {
        $this.jinit_TransformInfo_0()
        $this.initFields_TransformInfoHttp()
        $this.abContext = [AbContext]::new().jinit_AbContext_2($propertiesHashMap, $pageContext)
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $this.logUtil.putF_3(('Properties HashMap: ' + $propertiesHashMap.toString_0()), $this, 'Constructor(HashMap, HashMap, PageContext)')
        }
        $this.set_1($databaseHashMap)
        return $this
    }
    [object] jinit_TransformInfoHttp_2($propertiesHashMap, $pageContext) {
        $this.jinit_TransformInfo_0()
        $this.initFields_TransformInfoHttp()
        $this.abContext = [AbContext]::new().jinit_AbContext_2($propertiesHashMap, $pageContext)
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $this.logUtil.putF_3(('Properties HashMap: ' + $propertiesHashMap.toString_0()), $this, 'Constructor(HashMap, PageContext)')
        }
        $this.set_1($propertiesHashMap)
        return $this
    }
    [object] jinit_TransformInfoHttp_1($parentViewOfThisTransformInfoInterface) {
        $this.jinit_TransformInfo_0()
        $this.initFields_TransformInfoHttp()
        $this.abContext = [AbContext]::new().jinit_AbContext_2($parentViewOfThisTransformInfoInterface.getPropertiesHashMap_0(), $parentViewOfThisTransformInfoInterface.getPageContext_0())
        return $this
    }
    [void] set_1($hashMap) {
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $this.logUtil.putF_3(('Properties HashMap: ' + $hashMap.toString_0()), $this, 'set()')
        }
        $transformInfoData = [TransformInfoData]::getInstance_0()
        $this.setName_1($hashMap.get_1($transformInfoData.NAME))
        $this.setStoreName_1($hashMap.get_1([StoreFrontData]::getInstance_0().NAME))
        $this.setObjectFile_1($hashMap.get_1($transformInfoData.OBJECTFILENAME))
        $this.setObject_1($hashMap.get_1($transformInfoData.OBJECT))
        $stringValidationUtil = [StringValidationUtil]::getInstance_0()
        $objectConfigString = $hashMap.get_1($transformInfoData.OBJECTCONFIG)
        if ($stringValidationUtil.isValidRequired_3($objectConfigString, 10, [AbSqlData]::MAXBLOB)) {
            $this.setObjectConfig_1($objectConfigString)
        } else {
            $this.setObjectConfig_1([TransformInfoObjectConfig]::new().jinit_TransformInfoObjectConfig_1($this).toString_0())
        }
        if ((-not $stringValidationUtil.isEmpty_1($hashMap.get_1($transformInfoData.OBJECTCONFIGFILENAME)))) {
            $this.setObjectConfigFile_1($hashMap.get_1($transformInfoData.OBJECTCONFIGFILENAME))
        }
        $this.setTemplateFile_1($hashMap.get_1($transformInfoData.TEMPLATEFILENAME))
        $this.setTemplate_1($hashMap.get_1($transformInfoData.TEMPLATE))
        $this.setDataFile_1($hashMap.get_1($transformInfoData.DATAFILENAME))
        $this.setData_1($hashMap.get_1($transformInfoData.DATA))
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORY)) {
            $this.logUtil.putF_3($this.log_0(), $this, 'set()')
        }
    }
    [object] getWeblisketSession_0() {
        return $this.abContext.getWeblisketSession_0()
        return $null
    }
    [object] getPageContext_0() {
        return $this.abContext.getPageContext_0()
        return $null
    }
    [object] getPropertiesHashMap_0() {
        return $this.abContext.getPropertiesHashMap_0()
        return $null
    }
    [object] getTemplateFilePath_0() {
        return [AbPath]::new().jinit_AbPath_2(([URLGLOBALS]::getMainPath_0() + [FREEBLISKET_PATH_GLOBALS]::getInstance_0().XSLPATH), $this.getTemplateFile_0())
        return $null
    }
    [object] getObjectConfigFilePath_0() {
        return [AbPath]::new().jinit_AbPath_2(([URLGLOBALS]::getMainPath_0() + [FREEBLISKET_PATH_GLOBALS]::getInstance_0().XSLPATH), $this.getObjectConfigFile_0())
        return $null
    }
    [object] getDataFilePath_0() {
        return [AbPath]::new().jinit_AbPath_2(([URLGLOBALS]::getMainPath_0() + [FREEBLISKET_PATH_GLOBALS]::getInstance_0().XSLPATH), $this.getDataFile_0())
        return $null
    }
}


