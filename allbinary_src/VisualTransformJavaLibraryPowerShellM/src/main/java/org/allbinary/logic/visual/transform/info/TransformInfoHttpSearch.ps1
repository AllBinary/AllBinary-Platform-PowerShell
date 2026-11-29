# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info

class TransformInfoHttpSearch : TransformInfoHttp {

    [void] initFields_TransformInfoHttpSearch() {
    }
    [object] jinit_TransformInfoHttpSearch_1($searchRequest) {
        $this.jinit_TransformInfoHttp_2($searchRequest.getPropertiesHashMap_0(), $searchRequest.getPageContext_0())
        $this.initFields_TransformInfoHttpSearch()
        if ((-not [JR]::isNull($searchRequest.getStoreFront_0().getName_0()))) {
            $this.setStoreName_1($searchRequest.getStoreFront_0().getName_0())
        } else {
            $this.setStoreName_1([StringUtil]::getInstance_0().EMPTY_STRING)
        }
        $dataFileName_l = $searchRequest.getXslFile_0()
        $this.setTemplateFile_1($dataFileName_l)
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
}


