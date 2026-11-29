# Generated Code Do Not Modify
# package org.allbinary.business.category.store.theme

class StoreThemeCategory : Category {
    static [string] $jinterfaces = ' StoreThemeCategoryInterface '
    [object] $transformInfoInterface = $null
    [object] $themeVector = $null

    [void] initFields_StoreThemeCategory() {
    }
    [object] jinit_StoreThemeCategory_3($transformInfoInterface_l, $categoryPropertiesFactoryInterface, $level) {
        $this.jinit_Category_2($categoryPropertiesFactoryInterface, $level)
        $this.initFields_StoreThemeCategory()
        $this.transformInfoInterface = $transformInfoInterface_l
        $this.themeVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        return $this
    }
    [object] jinit_StoreThemeCategory_4([object]$transformInfoInterface_l, [object]$rootCategoryInterface, [object]$parentCategoryInterface, [object]$categoryPropertiesFactoryInterface) {
        $this.jinit_Category_3($rootCategoryInterface, $parentCategoryInterface, $categoryPropertiesFactoryInterface)
        $this.initFields_StoreThemeCategory()
        $this.transformInfoInterface = $transformInfoInterface_l
        $this.themeVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        return $this
    }
    [object] jinit_StoreThemeCategory_4([object]$transformInfoInterface_l, [object]$node, [object]$categoryPropertiesFactoryInterface, [int]$level) {
        $this.jinit_Category_2($categoryPropertiesFactoryInterface, $level)
        $this.initFields_StoreThemeCategory()
        $this.transformInfoInterface = $transformInfoInterface_l
        $this.themeVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.addThemes_1($node)
        return $this
    }
    [object] jinit_StoreThemeCategory_5($transformInfoInterface_l, $node, $rootCategoryInterface, $parentCategoryInterface, $categoryPropertiesFactoryInterface) {
        $this.jinit_Category_3($rootCategoryInterface, $parentCategoryInterface, $categoryPropertiesFactoryInterface)
        $this.initFields_StoreThemeCategory()
        $this.transformInfoInterface = $transformInfoInterface_l
        $this.themeVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.addThemes_1($node)
        return $this
    }
    [object] getTransformInfoInterface_0() {
        return $this.transformInfoInterface
        return $null
    }
    [void] addThemes_1($node) {
        $themesNode = [DomSearchHelper]::getNode_2([ThemesData]::getInstance_0().NAME, $node.getChildNodes_0())
        $nodeList = $themesNode.getChildNodes_0()
        $index = 0
        for (; ($index -lt $nodeList.getLength_0()); $index++) {
            $themeNode = $nodeList.item_1($index)
            if (($themeNode.getNodeName_0().compareTo_1([ThemeData]::getInstance_0().NAME) -eq 0)) {
                $this.themeVector.add_1([ThemeValidation]::new().jinit_ThemeValidation_2($this, $themeNode))
            }
        }
    }
    [void] addTheme_1($themeValidation) {
        $this.themeVector.add_1($themeValidation)
    }
    [object] getThemes_0() {
        return $this.themeVector
        return $null
    }
    [object] isValid_0() {
        if ((-not ([Category]$this).isValid_0().booleanValue_0())) {
            return $false
        }
        return $true
        return $null
    }
    [object] toHashMap_0() {
        $categoryHashMap = ([Category]$this).toHashMap_0()
        $categoryHashMap.put_2([ThemesData]::getInstance_0().NAME, $this.themeVector)
        return $categoryHashMap
        return $null
    }
    [object] toVector_0() {
        $categoryVector = ([Category]$this).toVector_0()
        return $categoryVector
        return $null
    }
}


