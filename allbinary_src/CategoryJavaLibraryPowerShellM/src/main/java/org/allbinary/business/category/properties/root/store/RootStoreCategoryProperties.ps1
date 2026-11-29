# Generated Code Do Not Modify
# package org.allbinary.business.category.properties.root.store

class RootStoreCategoryProperties : JObject {
    static [string] $jinterfaces = ' RootCategoryPropertiesInterface CategoryPropertiesInterface '
    [object] $logUtil = $null
    [object] $pathData = $null
    [object] $fileAbPath = $null
    [object] $abPath = $null
    [object] $category = $null
    [object] $isRealRoot = $false
    [object] $webAppAbPath = $null
    [object] $transformInfoInterface = $null

    [void] initFields_RootStoreCategoryProperties() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.pathData = [AbPathData]::getInstance_0()
    }
    [object] jinit_RootStoreCategoryProperties_1($transformInfoInterface_l) {
        $this.jinit_JObject_0()
        $this.initFields_RootStoreCategoryProperties()
        $this.transformInfoInterface = $transformInfoInterface_l
        $this.abPath = [AbPath]::createAbPath_0()
        $this.category = [CategoryData]::getInstance_0().ROOTCATEGORY
        $this.isRealRoot = $true
        $this.initPath_0()
        $this.log_0()
        return $this
    }
    [object] jinit_RootStoreCategoryProperties_2([object]$transformInfoInterface_l, [object]$categoryAbPath) {
        $this.jinit_JObject_0()
        $this.initFields_RootStoreCategoryProperties()
        $this.transformInfoInterface = $transformInfoInterface_l
        $this.abPath = $categoryAbPath
        $this.category = $this.pathData.getNameFromPath_1($categoryAbPath.toString_0())
        if ([StringValidationUtil]::getInstance_0().isEmpty_1($this.category)) {
            $this.isRealRoot = $true
            $this.category = [CategoryData]::getInstance_0().ROOTCATEGORY
        }
        $this.initPath_0()
        $this.log_0()
        return $this
    }
    [object] jinit_RootStoreCategoryProperties_2([object]$transformInfoInterface_l, [object]$node) {
        $this.jinit_JObject_0()
        $this.initFields_RootStoreCategoryProperties()
        $this.transformInfoInterface = $transformInfoInterface_l
        $categoryPath = [CategoryUtil]::getNameFromNode_1($node)
        $this.abPath = [AbPath]::new().jinit_AbPath_2($categoryPath, [StringUtil]::getInstance_0().EMPTY_STRING)
        $this.category = $this.pathData.getNameFromPath_1($categoryPath)
        if ([StringValidationUtil]::getInstance_0().isEmpty_1($this.category)) {
            $this.isRealRoot = $true
            $this.category = [CategoryData]::getInstance_0().ROOTCATEGORY
        }
        $this.initPath_0()
        $this.log_0()
        return $this
    }
    [object] jinit_RootStoreCategoryProperties_2([object]$transformInfoInterface_l, [object]$categoryPropertiesHashMap) {
        $this.jinit_JObject_0()
        $this.initFields_RootStoreCategoryProperties()
        $this.transformInfoInterface = $transformInfoInterface_l
        $categoryPath = [JString]::newString_1($categoryPropertiesHashMap.get_1([CategoryData]::getInstance_0().NAME))
        $this.abPath = [AbPath]::new().jinit_AbPath_2($categoryPath, [StringUtil]::getInstance_0().EMPTY_STRING)
        $this.category = $this.pathData.getNameFromPath_1($categoryPath)
        if ([StringValidationUtil]::getInstance_0().isEmpty_1($this.category)) {
            $this.isRealRoot = $true
            $this.category = [CategoryData]::getInstance_0().ROOTCATEGORY
        }
        $this.initPath_0()
        $this.log_0()
        return $this
    }
    [void] initPath_0() {
        $transformInfoHttpStoreInterface = $this.transformInfoInterface
        $storeFrontInterface = [StoreFrontFactory]::getInstance_1($transformInfoHttpStoreInterface.getStoreName_0())
        $postPath = ($storeFrontInterface.getCurrentHostNamePath_0() + $storeFrontInterface.getCategoryPath_0())
        $httpServletRequest = $transformInfoHttpStoreInterface.getPageContext_0().getRequest_0()
        $this.webAppAbPath = [AbPath]::new().jinit_AbPath_2(([JR]::str($httpServletRequest.getContextPath_0()) + $postPath), [StringUtil]::getInstance_0().EMPTY_STRING)
        $this.setRootFilePath_1([AbPath]::new().jinit_AbPath_2(([URLGLOBALS]::getMainPath_0() + $postPath), [StringUtil]::getInstance_0().EMPTY_STRING))
    }
    [object] isRealRoot_0() {
        return $this.isRealRoot
        return $null
    }
    [object] isRoot_0() {
        return $true
        return $null
    }
    [object] getKey_0() {
        return $this.getValue_0()
        return $null
    }
    [void] setPath_1($path) {
        $this.abPath = $path
    }
    [void] setRootFilePath_1($value) {
        $this.fileAbPath = $value
    }
    [object] getRootFilePath_0() {
        return $this.fileAbPath
        return $null
    }
    [object] getValue_0() {
        return $this.category
        return $null
    }
    [object] getWebAppPath_0() {
        return $this.webAppAbPath
        return $null
    }
    [object] getPath_1($categoryHierarchyInterface) {
        return $this.abPath
        return $null
    }
    [object] getFileName_0() {
        return (([JR]::str($this.getValue_0()) + [AbPathData]::getInstance_0().EXTENSION_SEP) + [CategoryData]::getInstance_0().UNCRYPTED_EXTENSION)
        return $null
    }
    [void] setValue_1($value) {
        $this.category = $value
    }
    [object] isValid_0() {
        return $true
        return $null
    }
    [object] toHashMap_0() {
        $categoryHashMap = [StdUtil]::getInstance_0().createHashMap_0()
        $categoryHashMap.put_2([CategoryData]::getInstance_0().NAME, $this.getValue_0())
        return $categoryHashMap
        return $null
    }
    [object] toVector_0() {
        $categoryVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $categoryVector.add_1($this.getValue_0())
        return $categoryVector
        return $null
    }
    [object] toValidationInfoDoc_0() {
        return $null
        return $null
    }
    [object] toValidationInfoNode_1($document) {
        return $null
        return $null
    }
    [object] validationInfo_0() {
        return $null
        return $null
    }
    [void] log_0() {
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().CATEGORY)) {
            $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1('filePath = ').append_1($this.fileAbPath.toString_0()).append_1("`npath = ").append_1($this.abPath.toString_0()).append_1("`ncategory = ").append_1($this.category).toString_0(), $this, 'log()')
        }
    }
}


