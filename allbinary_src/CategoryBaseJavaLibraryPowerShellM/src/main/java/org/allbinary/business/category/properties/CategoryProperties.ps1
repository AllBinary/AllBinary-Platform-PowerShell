# Generated Code Do Not Modify
# package org.allbinary.business.category.properties

class CategoryProperties : JObject {
    static [string] $jinterfaces = ' CategoryPropertiesInterface '
    [object] $logUtil = $null
    [object] $category = $null
    static [object] $MAXDEPTH = 100

    [void] initFields_CategoryProperties() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_CategoryProperties_1([string]$name) {
        $this.jinit_JObject_0()
        $this.initFields_CategoryProperties()
        $this.category = $name
        return $this
    }
    [object] jinit_CategoryProperties_1([object]$node) {
        $this.jinit_JObject_0()
        $this.initFields_CategoryProperties()
        $this.category = [CategoryUtil]::getNameFromNode_1($node)
        return $this
    }
    [object] jinit_CategoryProperties_1([object]$categoryPropertiesHashMap) {
        $this.jinit_JObject_0()
        $this.initFields_CategoryProperties()
        $this.category = [JString]::newString_1($categoryPropertiesHashMap.get_1([CategoryData]::getInstance_0().NAME))
        return $this
    }
    [object] isRealRoot_0() {
        return $false
        return $null
    }
    [object] isRoot_0() {
        return $false
        return $null
    }
    [object] getKey_0() {
        return $this.getValue_0()
        return $null
    }
    [object] getValue_0() {
        return $this.category
        return $null
    }
    [object] getPath_1($categoryHierarchyInterface) {
        $abPathData = [AbPathData]::getInstance_0()
        $pathStringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $nextParentCategoryInterface = $categoryHierarchyInterface.getParent_0()
        if ((-not [JR]::eq($this, $nextParentCategoryInterface.getProperties_0()))) {
            $depthIndex = 0
            while ((-not [JR]::isNull($nextParentCategoryInterface))) {
                if ($nextParentCategoryInterface.getProperties_0().isRealRoot_0()) {
                    break
                }
                if ($nextParentCategoryInterface.getProperties_0().isRoot_0()) {
                    $list.addAt_2(0, $nextParentCategoryInterface.getPath_0().toString_0())
                } else {
                    $pathStringBuffer.delete_2(0, $pathStringBuffer.length_0())
                    $list.addAt_2(0, $pathStringBuffer.append_1($abPathData.SEPARATOR).append_1($nextParentCategoryInterface.getProperties_0().getValue_0()).toString_0())
                }
                if (([JR]::eq($nextParentCategoryInterface, $nextParentCategoryInterface.getHierarchy_0().getParent_0()))) {
                    break
                }
                $nextParentCategoryInterface = $nextParentCategoryInterface.getHierarchy_0().getParent_0()
                $depthIndex++
                if (($depthIndex -gt [CategoryProperties]::MAXDEPTH)) {
                    throw [JR]::throwable([Exception]::new().jinit_Exception_1('Probably Major Error'))
                }
            }
        }
        $pathStringBuffer.delete_2(0, $pathStringBuffer.length_0())
        $pathStringBuffer.append_1($abPathData.SEPARATOR).append_1($this.getValue_0())
        $size = $list.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $pathStringBuffer.append_1($list.get_1($index))
        }
        $pathStringBuffer.append_1($abPathData.SEPARATOR)
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().CATEGORY)) {
            $this.logUtil.putF_3(('path = ' + $pathStringBuffer.toString_0()), $this, 'getPath')
        }
        return [AbPath]::new().jinit_AbPath_2($pathStringBuffer.toString_0(), [StringUtil]::getInstance_0().EMPTY_STRING)
        return $null
    }
    [object] getFileName_0() {
        return (([JR]::str($this.getValue_0()) + [AbPathData]::getInstance_0().EXTENSION_SEP) + [CategoryData]::getInstance_0().UNCRYPTED_EXTENSION)
        return $null
    }
    [object] getWebAppPath_0() {
        throw [JR]::throwable([Exception]::new().jinit_Exception_1('Not Root'))
        return $null
    }
    [void] setValue_1($value) {
        $this.category = $value
    }
    [object] isValid_0() {
        $returnBoolean = $false
        if ([StringValidationUtil]::getInstance_0().isValidRequired_3($this.category, 1, [AbSqlData]::MAXSTRING)) {
            $returnBoolean = $true
        }
        return $returnBoolean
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


