# Generated Code Do Not Modify
# package org.allbinary.business.category.properties.root

class RootCategoryPropertiesAbstract : JObject {
    static [string] $jinterfaces = ' RootCategoryPropertiesInterface '
    [object] $category = $null
    [object] $fileName = $null

    [void] initFields_RootCategoryPropertiesAbstract() {
        $this.category = [CategoryData]::getInstance_0().ROOTCATEGORY
        $this.fileName = (($this.category + [AbPathData]::getInstance_0().EXTENSION_SEP) + [CategoryData]::getInstance_0().UNCRYPTED_EXTENSION)
    }
    [object] jinit_RootCategoryPropertiesAbstract_0() {
        $this.jinit_JObject_0()
        $this.initFields_RootCategoryPropertiesAbstract()
        return $this
    }
    [object] getKey_0() {
        return $this.getValue_0()
        return $null
    }
    [object] getValue_0() {
        return $this.category
        return $null
    }
    [void] setValue_1($value) {
        throw [JR]::throwable([Exception]::new().jinit_Exception_1('No Value Allowed'))
    }
    [void] setRootFilePath_1([object]$value) {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
    }
    [void] setRootFilePath_1([string]$value) {
        throw [JR]::throwable([Exception]::new().jinit_Exception_1('No Value Allowed'))
    }
    [object] getRootFilePath_0() {
        throw [JR]::throwable([Exception]::new().jinit_Exception_1('No Value Allowed'))
        return $null
    }
    [object] isRealRoot_0() {
        throw [JR]::throwable([Exception]::new().jinit_Exception_1('No A Real Root'))
        return $null
    }
    [object] isRoot_0() {
        throw [JR]::throwable([Exception]::new().jinit_Exception_1('Root but not implemented'))
        return $null
    }
    [object] getWebAppPath_1($categoryHierarchyInterface) {
        throw [JR]::throwable([Exception]::new().jinit_Exception_1('Not Root'))
        return $null
    }
    [object] getPath_1($categoryHierarchyInterface) {
        return [AbPath]::createAbPath_0()
        return $null
    }
    [object] getFileName_0() {
        return $this.fileName
        return $null
    }
    [object] isValid_0() {
        return $true
        return $null
    }
    [object] toHashMap_0() {
        $categoryHashMap = [StdUtil]::getInstance_0().createHashMap_0()
        $categoryHashMap.put_2([CategoryData]::getInstance_0().NAME, $this.category)
        return $categoryHashMap
        return $null
    }
    [object] toVector_0() {
        $categoryVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $categoryVector.add_1($this.category)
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
}


