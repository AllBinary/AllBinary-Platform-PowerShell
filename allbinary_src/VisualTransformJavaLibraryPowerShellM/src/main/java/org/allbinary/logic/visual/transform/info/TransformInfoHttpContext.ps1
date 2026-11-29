# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info

class TransformInfoHttpContext : TransformInfoHttp {
    [object] $logUtil = $null

    [void] initFields_TransformInfoHttpContext() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_TransformInfoHttpContext_3($databaseHashMap, $propertiesHashMap, $pageContext) {
        $this.jinit_TransformInfoHttp_3($databaseHashMap, $propertiesHashMap, $pageContext)
        $this.initFields_TransformInfoHttpContext()
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1('Database HashMap: ')
            $stringBuffer.append_1($databaseHashMap.toString_0())
            $stringBuffer.append_1("`nProperties HashMap: ")
            $stringBuffer.append_1($propertiesHashMap.toString_0())
            $this.logUtil.putF_3($stringBuffer.toString_0(), $this, $this.commonStrings.CONSTRUCTOR)
        }
        $this.setStoreName_1([StringUtil]::getInstance_0().EMPTY_STRING)
        return $this
    }
    [object] jinit_TransformInfoHttpContext_2($propertiesHashMap, $pageContext) {
        $this.jinit_TransformInfoHttp_2($propertiesHashMap, $pageContext)
        $this.initFields_TransformInfoHttpContext()
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $this.logUtil.putF_3(('Properties HashMap: ' + $propertiesHashMap.toString_0()), $this, $this.commonStrings.CONSTRUCTOR)
        }
        $this.setStoreName_1([StringUtil]::getInstance_0().EMPTY_STRING)
        return $this
    }
    [object] getPath_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1([URLGLOBALS]::getMainPath_0())
        $stringBuffer.append_1([FREEBLISKET_PATH_GLOBALS]::getInstance_0().XSLPATH)
        $stringBuffer.append_1([FREEBLISKET_PATH_GLOBALS]::getInstance_0().INSTALLPATH)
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
}


