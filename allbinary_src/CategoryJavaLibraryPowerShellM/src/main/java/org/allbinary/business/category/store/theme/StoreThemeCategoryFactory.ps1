# Generated Code Do Not Modify
# package org.allbinary.business.category.store.theme

class StoreThemeCategoryFactory : JObject {
    static [string] $jinterfaces = ' CategoryFactoryInterface '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $transformInfoInterface = $null

    [void] initFields_StoreThemeCategoryFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_StoreThemeCategoryFactory_1($transformInfoInterface_l) {
        $this.jinit_JObject_0()
        $this.initFields_StoreThemeCategoryFactory()
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().CATEGORY)) {
            $this.logUtil.putF_3($this.commonStrings.START, $this, 'StoreCategoryFactory(TransformInfoInterface transformInfoInterface)')
        }
        $this.transformInfoInterface = $transformInfoInterface_l
        return $this
    }
    [object] getRootInstance_0() {
        try {
            $categoryPropertiesFactoryInterface = [RootStoreThemeCategoryPropertiesFactory]::new().jinit_RootStoreThemeCategoryPropertiesFactory_1($this.transformInfoInterface)
            return [StoreThemeCategory]::new().jinit_StoreThemeCategory_3($this.transformInfoInterface, $categoryPropertiesFactoryInterface, 0)
        } catch {
            $jcaughtN71164 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71164, [Exception])) {
                $e = $jcaughtN71164
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().ENTITYFACTORYERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'getRootInstance()', $e)
            }
            return $null
            } else {
                throw $jcaughtN71164
            }
        }
        return $null
    }
    [object] getRootInstance_1($categoryAbPath) {
        try {
            $level = [CategoryUtil]::getPathLevel_1($categoryAbPath)
            $categoryPropertiesFactoryInterface = [RootStoreThemeCategoryPropertiesFactory]::new().jinit_RootStoreThemeCategoryPropertiesFactory_2($this.transformInfoInterface, $categoryAbPath)
            return [StoreThemeCategory]::new().jinit_StoreThemeCategory_3($this.transformInfoInterface, $categoryPropertiesFactoryInterface, $level)
        } catch {
            $jcaughtN71488 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71488, [Exception])) {
                $e = $jcaughtN71488
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().ENTITYFACTORYERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'getRootInstance(String)', $e)
            }
            return $null
            } else {
                throw $jcaughtN71488
            }
        }
        return $null
    }
    [object] getRootInstanceFromNode_1($node) {
        try {
            $categoryPropertiesFactoryInterface = [RootStoreThemeCategoryPropertiesFactory]::new().jinit_RootStoreThemeCategoryPropertiesFactory_2($this.transformInfoInterface, $node)
            $categoryPath = [AbPath]::new().jinit_AbPath_2([CategoryUtil]::getNameFromNode_1($node), [StringUtil]::getInstance_0().EMPTY_STRING)
            $level = [CategoryUtil]::getPathLevel_1($categoryPath)
            return [StoreThemeCategory]::new().jinit_StoreThemeCategory_4($this.transformInfoInterface, $node, $categoryPropertiesFactoryInterface, $level)
        } catch {
            $jcaughtN71894 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71894, [Exception])) {
                $e = $jcaughtN71894
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().ENTITYFACTORYERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'getRootInstance(node)', $e)
            }
            return $null
            } else {
                throw $jcaughtN71894
            }
        }
        return $null
    }
    [object] getInstance_2([string]$categoryPath, [int]$level) {
        try {
            $categoryPropertiesFactoryInterface = [CategoryPropertiesFactory]::new().jinit_CategoryPropertiesFactory_1($categoryPath)
            return [StoreThemeCategory]::new().jinit_StoreThemeCategory_3($this.transformInfoInterface, $categoryPropertiesFactoryInterface, $level)
        } catch {
            $jcaughtN72397 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72397, [Exception])) {
                $e = $jcaughtN72397
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().ENTITYFACTORYERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'getInstance(String, int)', $e)
            }
            return $null
            } else {
                throw $jcaughtN72397
            }
        }
        return $null
    }
    [object] getInstance_3([object]$rootCategoryInterface, [object]$parentCategoryInterface, [string]$categoryPath) {
        try {
            $categoryPropertiesFactoryInterface = [CategoryPropertiesFactory]::new().jinit_CategoryPropertiesFactory_1($categoryPath)
            return [StoreThemeCategory]::new().jinit_StoreThemeCategory_4($this.transformInfoInterface, $rootCategoryInterface, $parentCategoryInterface, $categoryPropertiesFactoryInterface)
        } catch {
            $jcaughtN72755 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72755, [Exception])) {
                $e = $jcaughtN72755
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().ENTITYFACTORYERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'getInstance(CategoryInterface, CategoryInterface , String, int)', $e)
            }
            return $null
            } else {
                throw $jcaughtN72755
            }
        }
        return $null
    }
    [object] getInstance_2([object]$node, [int]$level) {
        try {
            $categoryPropertiesFactoryInterface = [CategoryPropertiesFactory]::new().jinit_CategoryPropertiesFactory_1($node)
            return [StoreThemeCategory]::new().jinit_StoreThemeCategory_3($this.transformInfoInterface, $categoryPropertiesFactoryInterface, $level)
        } catch {
            $jcaughtN73139 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN73139, [Exception])) {
                $e = $jcaughtN73139
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().ENTITYFACTORYERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'getInstance(Node, int)', $e)
            }
            return $null
            } else {
                throw $jcaughtN73139
            }
        }
        return $null
    }
    [object] getInstance_3([object]$rootCategoryInterface, [object]$parentCategoryInterface, [object]$node) {
        try {
            $categoryPropertiesFactoryInterface = [CategoryPropertiesFactory]::new().jinit_CategoryPropertiesFactory_1($node)
            return [StoreThemeCategory]::new().jinit_StoreThemeCategory_4($this.transformInfoInterface, $rootCategoryInterface, $parentCategoryInterface, $categoryPropertiesFactoryInterface)
        } catch {
            $jcaughtN73493 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN73493, [Exception])) {
                $e = $jcaughtN73493
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().ENTITYFACTORYERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'getInstance(CategoryInterface, CategoryInterface, Node, int)', $e)
            }
            return $null
            } else {
                throw $jcaughtN73493
            }
        }
        return $null
    }
    [object] getInstance_2([object]$categoryPropertiesHashMap, [int]$level) {
        try {
            $categoryPropertiesFactoryInterface = [CategoryPropertiesFactory]::new().jinit_CategoryPropertiesFactory_1($categoryPropertiesHashMap)
            return [StoreThemeCategory]::new().jinit_StoreThemeCategory_3($this.transformInfoInterface, $categoryPropertiesFactoryInterface, $level)
        } catch {
            $jcaughtN73873 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN73873, [Exception])) {
                $e = $jcaughtN73873
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().ENTITYFACTORYERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'getInstance(HashMap)', $e)
            }
            return $null
            } else {
                throw $jcaughtN73873
            }
        }
        return $null
    }
    [object] getInstance_3([object]$rootCategoryInterface, [object]$parentCategoryInterface, [object]$categoryPropertiesHashMap) {
        try {
            $categoryPropertiesFactoryInterface = [CategoryPropertiesFactory]::new().jinit_CategoryPropertiesFactory_1($categoryPropertiesHashMap)
            return [StoreThemeCategory]::new().jinit_StoreThemeCategory_4($this.transformInfoInterface, $rootCategoryInterface, $parentCategoryInterface, $categoryPropertiesFactoryInterface)
        } catch {
            $jcaughtN74231 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN74231, [Exception])) {
                $e = $jcaughtN74231
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().ENTITYFACTORYERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'getInstance(CategoryInterface, CategoryInterface, HashMap)', $e)
            }
            return $null
            } else {
                throw $jcaughtN74231
            }
        }
        return $null
    }
}


