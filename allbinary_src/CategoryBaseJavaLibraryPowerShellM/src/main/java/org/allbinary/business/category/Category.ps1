# Generated Code Do Not Modify
# package org.allbinary.business.category

class Category : JObject {
    static [string] $jinterfaces = ' CategoryInterface '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $categoryHierarchyInterface = $null
    [object] $categoryPropertiesInterface = $null
    [object] $childCategoryVector = $null
    [object] $typeVector = $null
    [object] $PROPERTIES = $null
    [object] $CATEGORY = $null
    static [object] $NOT_ROOT = 'This is not the root so it has no file path.'

    [void] initFields_Category() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.childCategoryVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.typeVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.PROPERTIES = 1
        $this.CATEGORY = 0
    }
    [object] jinit_Category_1($categoryPropertiesFactoryInterface) {
        $this.jinit_JObject_0()
        $this.initFields_Category()
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().CATEGORY)) {
            $this.logUtil.putF_3($this.commonStrings.CONSTRUCTOR, $this, 'Category(CategoryPropertiesFactoryInterface)')
        }
        $this.categoryPropertiesInterface = $categoryPropertiesFactoryInterface.getInstance_0()
        $this.categoryHierarchyInterface = [CategoryHierarchy]::new().jinit_CategoryHierarchy_2($this, $this)
        $this.log_0()
        return $this
    }
    [object] jinit_Category_2($categoryPropertiesFactoryInterface, $level) {
        $this.jinit_JObject_0()
        $this.initFields_Category()
        $this.categoryPropertiesInterface = $categoryPropertiesFactoryInterface.getInstance_0()
        $this.categoryHierarchyInterface = [CategoryHierarchy]::new().jinit_CategoryHierarchy_3($this, $this, $level)
        $this.log_0()
        return $this
    }
    [object] jinit_Category_3($rootCategoryInterface, $parentCategoryInterface, $categoryPropertiesFactoryInterface) {
        $this.jinit_JObject_0()
        $this.initFields_Category()
        $this.categoryPropertiesInterface = $categoryPropertiesFactoryInterface.getInstance_0()
        $this.categoryHierarchyInterface = [CategoryHierarchy]::new().jinit_CategoryHierarchy_2($rootCategoryInterface, $parentCategoryInterface)
        $this.log_0()
        return $this
    }
    [object] getKey_0() {
        return $this.categoryPropertiesInterface.getKey_0()
        return $null
    }
    [object] getRootFilePath_0() {
        $rootAbPath = [AbPath]::new().jinit_AbPath_2([Category]::NOT_ROOT, [StringUtil]::getInstance_0().EMPTY_STRING)
        $categoryInterface = $this.categoryHierarchyInterface.getRoot_0()
        if ($categoryInterface.getProperties_0().isRoot_0()) {
            $rootCategoryPropertiesInterface = $categoryInterface.getProperties_0()
            $rootAbPath = $rootCategoryPropertiesInterface.getRootFilePath_0()
        }
        return $rootAbPath
        return $null
    }
    [object] getFilePath_0() {
        return [AbPath]::new().jinit_AbPath_2(($this.getRootFilePath_0().toString_0() + $this.getProperties_0().getPath_1($this.getHierarchy_0()).toString_0()), $this.getProperties_0().getFileName_0())
        return $null
    }
    [object] getWebAppPath_0() {
        $categoryInterface = $this.categoryHierarchyInterface.getRoot_0()
        return $categoryInterface.getProperties_0().getWebAppPath_0()
        return $null
    }
    [object] getPath_0() {
        return $this.categoryPropertiesInterface.getPath_1($this.categoryHierarchyInterface)
        return $null
    }
    [object] addChildProperty_1($categoryPropertiesInterface_l) {
        $this.typeVector.add_1($this.PROPERTIES)
        return $this.childCategoryVector.add_1($categoryPropertiesInterface_l)
        return $null
    }
    [object] addChild_1($categoryInterface) {
        $this.removeDuplicateChild_1($categoryInterface)
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().CATEGORY)) {
            $this.logUtil.putF_3('adding', $this, 'addChild')
        }
        $childCategoryHierarchyInterface = $categoryInterface.getHierarchy_0()
        $childCategoryHierarchyInterface.setParent_1($this)
        $childCategoryHierarchyInterface.setRoot_1($this.getHierarchy_0().getRoot_0())
        $categoryInterface.setHierarchy_1($childCategoryHierarchyInterface)
        $this.typeVector.add_1($this.CATEGORY)
        return $this.childCategoryVector.add_1($categoryInterface)
        return $null
    }
    [object] getChildNodes_0() {
        return $this.childCategoryVector
        return $null
    }
    [object] removeChild_1($categoryInterface) {
        $removalVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $bool_return = $false
        $size = $this.childCategoryVector.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            if (([JR]::eq($this.CATEGORY, $this.typeVector.get_1($index)))) {
                $anyType = $this.childCategoryVector.get_1($index)
                $currentCategoryInterface = $anyType
                if (($currentCategoryInterface.getProperties_0().getValue_0().compareTo_1($categoryInterface.getProperties_0().getValue_0()) -eq 0)) {
                    $removalVector.add_1($currentCategoryInterface)
                    $bool_return = $true
                }
            }
        }
        $this.removal_1($removalVector)
        return $bool_return
        return $null
    }
    [void] removal_1($removalVector) {
        $removalSize = $removalVector.size_0()
        $index = 0
        for (; ($index -lt $removalSize); $index++) {
            $anyType = $removalVector.get_1($index)
            $objectIndex = $this.childCategoryVector.indexOf_1($anyType)
            $this.typeVector.remove_1($objectIndex)
            $this.childCategoryVector.remove_1($objectIndex)
        }
    }
    [object] removeDuplicateChild_1($categoryInterface) {
        $removalVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $bool_return = $false
        $size = $this.childCategoryVector.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $anyType = $this.childCategoryVector.get_1($index)
            if (([JR]::eq($this.PROPERTIES, $this.typeVector.get_1($index)))) {
                $categoryPropertiesInterface_l = $anyType
                if (($categoryInterface.getProperties_0().getValue_0().compareTo_1($categoryPropertiesInterface_l.getValue_0()) -eq 0)) {
                    $removalVector.add_1($categoryPropertiesInterface_l)
                    $bool_return = $true
                    break
                }
            } elseif (([JR]::eq($this.CATEGORY, $this.typeVector.get_1($index)))) {
                $existingCategoryInterface = $anyType
                $categoryPropertiesInterface_l = $existingCategoryInterface.getProperties_0()
                if (($categoryInterface.getProperties_0().getValue_0().compareTo_1($categoryPropertiesInterface_l.getValue_0()) -eq 0)) {
                    $removalVector.add_1($existingCategoryInterface)
                    $bool_return = $true
                    break
                }
            }
        }
        $this.removal_1($removalVector)
        return $bool_return
        return $null
    }
    [object] isLeaf_0() {
        if (([JR]::isNull($this.childCategoryVector))) {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Category Error'))
        }
        if (($this.childCategoryVector.size_0() -eq 0)) {
            return $true
        } else {
            return $false
        }
        return $null
    }
    [object] getProperties_0() {
        return $this.categoryPropertiesInterface
        return $null
    }
    [void] setProperties_1($categoryPropertiesInterface_l) {
        $this.categoryPropertiesInterface = $categoryPropertiesInterface_l
    }
    [object] getHierarchy_0() {
        return $this.categoryHierarchyInterface
        return $null
    }
    [void] setHierarchy_1($categoryHierarchyInterface_l) {
        $this.categoryHierarchyInterface = $categoryHierarchyInterface_l
    }
    [object] isValid_0() {
        if ((-not $this.categoryPropertiesInterface.isValid_0().booleanValue_0())) {
            return $false
        }
        $size = $this.childCategoryVector.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $anyType = $this.childCategoryVector.get_1($index)
            if (([JR]::eq($this.PROPERTIES, $this.typeVector.get_1($index)))) {
                $categoryPropertiesInterface_l = $anyType
                if ((-not $categoryPropertiesInterface_l.isValid_0().booleanValue_0())) {
                    return $false
                }
            } elseif (([JR]::eq($this.CATEGORY, $this.typeVector.get_1($index)))) {
                $categoryInterface = $anyType
                if ((-not $categoryInterface.isValid_0().booleanValue_0())) {
                    return $false
                }
            }
        }
        return $true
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
    [object] toHashMap_0() {
        $categoryHashMap = $this.categoryPropertiesInterface.toHashMap_0()
        return $categoryHashMap
        return $null
    }
    [object] toVector_0() {
        $categoryVector = $this.categoryPropertiesInterface.toVector_0()
        $categoryVector.add_1($this.childCategoryVector)
        return $categoryVector
        return $null
    }
    [void] log_0() {
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().CATEGORY)) {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1('Category Name: ')
            $stringBuffer.append_1($this.categoryPropertiesInterface.getValue_0())
            $stringBuffer.append_1("`nPath = ")
            $stringBuffer.append_1($this.getPath_0().toString_0())
            $stringBuffer.append_1("`nFile Path: ")
            $stringBuffer.append_1($this.getFilePath_0().toString_0())
            $this.logUtil.putF_3($stringBuffer.toString_0(), $this, 'log()')
        }
    }
}


