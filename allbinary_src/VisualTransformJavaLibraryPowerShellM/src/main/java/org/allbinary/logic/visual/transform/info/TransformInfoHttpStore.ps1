# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info

class TransformInfoHttpStore : TransformInfoHttp {
    static [string] $jinterfaces = ' TransformInfoHttpStoreInterface '
    [object] $logUtil = $null

    [void] initFields_TransformInfoHttpStore() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_TransformInfoHttpStore_2($propertiesHashMap, $pageContext) {
        $this.jinit_TransformInfoHttp_3($propertiesHashMap, $pageContext, $true)
        $this.initFields_TransformInfoHttpStore()
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $this.logUtil.putF_3(('Properties HashMap: ' + $propertiesHashMap.toString_0()), $this, $this.commonStrings.CONSTRUCTOR)
        }
        return $this
    }
    [object] jinit_TransformInfoHttpStore_3([object]$databaseHashMap, [object]$propertiesHashMap, [object]$pageContext) {
        $this.jinit_TransformInfoHttp_3($databaseHashMap, $propertiesHashMap, $pageContext)
        $this.initFields_TransformInfoHttpStore()
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1('Database HashMap: ')
            $stringBuffer.append_1($databaseHashMap.toString_0())
            $stringBuffer.append_1("`nProperties HashMap: ")
            $stringBuffer.append_1($propertiesHashMap.toString_0())
            $this.logUtil.putF_3($stringBuffer.toString_0(), $this, 'Constructor(HashMap, HashMap , PageContext)')
        }
        $this.setStoreName_1($databaseHashMap.get_1([StoreFrontData]::getInstance_0().NAME))
        return $this
    }
    [object] jinit_TransformInfoHttpStore_3([object]$storeFrontInterface, [object]$propertiesHashMap, [object]$pageContext) {
        $this.jinit_TransformInfoHttp_2($propertiesHashMap, $pageContext)
        $this.initFields_TransformInfoHttpStore()
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $this.logUtil.putF_3(('Properties HashMap: ' + $propertiesHashMap.toString_0()), $this, $this.commonStrings.CONSTRUCTOR)
        }
        $this.setStoreName_1($storeFrontInterface.getName_0())
        return $this
    }
    [object] getPath_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1([URLGLOBALS]::getMainPath_0())
        $stringBuffer.append_1([FREEBLISKET_PATH_GLOBALS]::getInstance_0().XSLPATH)
        $stringBuffer.append_1($this.getStoreName_0())
        $stringBuffer.append_1([AbPathData]::getInstance_0().SEPARATOR)
        return $stringBuffer.toString_0()
        return $null
    }
    [object] getTemplateFilePath_0() {
        return [AbPath]::new().jinit_AbPath_2($this.getPath_0(), $this.getTemplateFile_0())
        return $null
    }
    [object] getObjectConfigFilePath_0() {
        return [AbPath]::new().jinit_AbPath_2($this.getPath_0(), $this.getObjectConfigFile_0())
        return $null
    }
    [object] getDataFilePath_0() {
        return [AbPath]::new().jinit_AbPath_2($this.getPath_0(), $this.getDataFile_0())
        return $null
    }
    [void] setStoreName_1($value) {
        ([TransformInfoHttp]$this).setStoreName_1($value)
    }
    [object] getStoreName_0() {
        return ([TransformInfoHttp]$this).getStoreName_0()
        return $null
    }
}


