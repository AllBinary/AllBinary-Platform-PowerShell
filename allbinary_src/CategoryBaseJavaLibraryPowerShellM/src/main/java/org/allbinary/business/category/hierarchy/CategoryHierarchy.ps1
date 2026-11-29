# Generated Code Do Not Modify
# package org.allbinary.business.category.hierarchy

class CategoryHierarchy : JObject {
    static [string] $jinterfaces = ' CategoryHierarchyInterface '
    [object] $rootCategoryInterface = $null
    [object] $parentCategoryInterface = $null
    [object] $level = 0

    [void] initFields_CategoryHierarchy() {
    }
    [object] jinit_CategoryHierarchy_2($rootCategoryInterface_l, $parentCategoryInterface_l) {
        $this.jinit_JObject_0()
        $this.initFields_CategoryHierarchy()
        $this.level = 0
        $this.setRoot_1($rootCategoryInterface_l)
        $this.setParent_1($parentCategoryInterface_l)
        return $this
    }
    [object] jinit_CategoryHierarchy_3([object]$rootCategoryInterface_l, [object]$parentCategoryInterface_l, [int]$level_l) {
        $this.jinit_JObject_0()
        $this.initFields_CategoryHierarchy()
        $this.level = $level_l
        $this.setRoot_1($rootCategoryInterface_l)
        $this.setParent_1($parentCategoryInterface_l)
        return $this
    }
    [object] jinit_CategoryHierarchy_3([object]$rootCategoryInterface_l, [object]$parentCategoryInterface_l, [object]$categoryPropertiesHashMap) {
        $this.jinit_JObject_0()
        $this.initFields_CategoryHierarchy()
        $levelString = [StringUtil]::getInstance_0().getNonNull_1($categoryPropertiesHashMap.get_1([CategoryData]::getInstance_0().LEVEL))
        $this.level = [JInteger]::valueOf_1($levelString).intValue_0()
        $this.setRoot_1($rootCategoryInterface_l)
        $this.setParent_1($parentCategoryInterface_l)
        return $this
    }
    [object] getLevel_0() {
        return $this.level
        return $null
    }
    [object] getLevelString_0() {
        return [JInteger]::toString_1($this.level)
        return $null
    }
    [void] setLevel_1($level_l) {
        $this.level = $level_l
    }
    [void] setParent_1($categoryInterface) {
        $this.parentCategoryInterface = $categoryInterface
    }
    [void] setRoot_1($categoryInterface) {
        $this.rootCategoryInterface = $categoryInterface
    }
    [object] getRoot_0() {
        return $this.rootCategoryInterface
        return $null
    }
    [object] getParent_0() {
        return $this.parentCategoryInterface
        return $null
    }
}


