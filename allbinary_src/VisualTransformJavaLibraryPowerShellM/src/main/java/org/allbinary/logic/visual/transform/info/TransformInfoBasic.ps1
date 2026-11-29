# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info

class TransformInfoBasic : AbContext {
    static [string] $jinterfaces = ' TransformInfoHttpInterface '
    [object] $storeFrontInterface = $null

    [void] initFields_TransformInfoBasic() {
    }
    [object] jinit_TransformInfoBasic_3($storeFrontInterface_l, $propertiesHashMap_l, $pageContext_l) {
        $this.jinit_AbContext_2($propertiesHashMap_l, $pageContext_l)
        $this.initFields_TransformInfoBasic()
        $this.storeFrontInterface = $storeFrontInterface_l
        return $this
    }
    [object] getStoreName_0() {
        return $this.storeFrontInterface.getName_0()
        return $null
    }
    [object] log_0() {
        return $this.commonStrings.NOT_IMPLEMENTED
        return $null
    }
    [void] override_1($hashMap) {
    }
    [object] getName_0() {
        return $null
        return $null
    }
    [object] getObjectFile_0() {
        return $null
        return $null
    }
    [object] getObject_0() {
        return $null
        return $null
    }
    [object] getObjectConfigInterface_0() {
        return $null
        return $null
    }
    [void] setObjectConfigInterface_1($transformInfoObjectConfigInterface) {
    }
    [object] getTemplateFilePath_0() {
        return $null
        return $null
    }
    [object] getTemplateFile_0() {
        return $null
        return $null
    }
    [object] getTemplate_0() {
        return $null
        return $null
    }
    [object] getDataFilePath_0() {
        return $null
        return $null
    }
    [object] getDataFile_0() {
        return $null
        return $null
    }
    [object] getDataDocument_0() {
        throw [JR]::throwable([Exception]::new().jinit_Exception_1($this.commonStrings.NOT_IMPLEMENTED))
        return $null
    }
    [void] setName_1($value) {
    }
    [void] setStoreName_1($value) {
    }
    [void] setObjectFile_1($value) {
    }
    [void] setObject_1($anyType) {
    }
    [void] setObjectConfigFile_1($value) {
    }
    [void] setTemplateFile_1($value) {
    }
    [void] setTemplate_1($value) {
    }
    [void] setDataFile_1($value) {
    }
    [void] setData_1($value) {
    }
    [void] setChild_0() {
    }
    [object] isChild_0() {
        return $true
        return $null
    }
    [object] getImportUriPath_0() {
        return $null
        return $null
    }
    [void] setImportUriPath_1($importUriPath) {
    }
    [object] getKey_0() {
        return $null
        return $null
    }
    [object] toVector_0() {
        return $null
        return $null
    }
    [object] toHashMap_0() {
        return $null
        return $null
    }
    [object] getWeblisketSession_0() {
        return ([AbContext]$this).getWeblisketSession_0()
        return $null
    }
    [object] getPageContext_0() {
        return ([AbContext]$this).getPageContext_0()
        return $null
    }
    [object] getPropertiesHashMap_0() {
        return ([AbContext]$this).getPropertiesHashMap_0()
        return $null
    }
}


