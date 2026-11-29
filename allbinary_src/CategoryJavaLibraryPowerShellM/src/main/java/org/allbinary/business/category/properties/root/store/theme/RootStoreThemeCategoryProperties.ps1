# Generated Code Do Not Modify
# package org.allbinary.business.category.properties.root.store.theme

class RootStoreThemeCategoryProperties : RootStoreCategoryProperties {

    [void] initFields_RootStoreThemeCategoryProperties() {
    }
    [object] jinit_RootStoreThemeCategoryProperties_1($transformInfoInterface_l) {
        $this.jinit_RootStoreCategoryProperties_1($transformInfoInterface_l)
        $this.initFields_RootStoreThemeCategoryProperties()
        return $this
    }
    [object] jinit_RootStoreThemeCategoryProperties_2([object]$transformInfoInterface_l, [object]$abPath_l) {
        $this.jinit_RootStoreCategoryProperties_2($transformInfoInterface_l, $abPath_l)
        $this.initFields_RootStoreThemeCategoryProperties()
        return $this
    }
    [object] jinit_RootStoreThemeCategoryProperties_2([object]$transformInfoInterface_l, [object]$node) {
        $this.jinit_RootStoreCategoryProperties_2($transformInfoInterface_l, $node)
        $this.initFields_RootStoreThemeCategoryProperties()
        return $this
    }
    [object] jinit_RootStoreThemeCategoryProperties_2([object]$transformInfoInterface_l, [object]$categoryPropertiesHashMap) {
        $this.jinit_RootStoreCategoryProperties_2($transformInfoInterface_l, $categoryPropertiesHashMap)
        $this.initFields_RootStoreThemeCategoryProperties()
        return $this
    }
    [void] initPath_0() {
        $transformInfoHttpStoreInterface = $this.transformInfoInterface
        $storeFrontInterface = [StoreFrontFactory]::getInstance_1($transformInfoHttpStoreInterface.getStoreName_0())
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1([AbPathData]::getInstance_0().SEPARATOR)
        $stringBuffer.append_1([FREEBLISKET_PATH_GLOBALS]::getInstance_0().XSLPATH)
        $stringBuffer.append_1($storeFrontInterface.getName_0())
        $stringBuffer.append_1([AbPathData]::getInstance_0().SEPARATOR)
        $stringBuffer.append_1([FREEBLISKET_PATH_GLOBALS]::getInstance_0().THEMEPATH)
        $abPath_l = [AbPath]::new().jinit_AbPath_2($stringBuffer.toString_0(), [StringUtil]::getInstance_0().EMPTY_STRING)
        $httpServletRequest = $transformInfoHttpStoreInterface.getPageContext_0().getRequest_0()
        $this.webAppAbPath = [AbPath]::new().jinit_AbPath_2(([JR]::str($httpServletRequest.getContextPath_0()) + $abPath_l.toString_0()), [StringUtil]::getInstance_0().EMPTY_STRING)
        $this.setRootFilePath_1([AbPath]::new().jinit_AbPath_2(([URLGLOBALS]::getMainPath_0() + $abPath_l.toString_0()), [StringUtil]::getInstance_0().EMPTY_STRING))
    }
}


