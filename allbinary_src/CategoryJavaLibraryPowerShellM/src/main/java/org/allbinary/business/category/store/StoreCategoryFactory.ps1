# Generated Code Do Not Modify
# package org.allbinary.business.category.store

class StoreCategoryFactory : CategoryAbstractFactory {
    static [string] $jinterfaces = ' CategoryFactoryInterface '
    [object] $logUtil = $null
    [object] $transformInfoInterface = $null

    [void] initFields_StoreCategoryFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_StoreCategoryFactory_1($transformInfoInterface_l) {
        $this.jinit_CategoryAbstractFactory_0()
        $this.initFields_StoreCategoryFactory()
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().CATEGORY)) {
            $this.logUtil.putF_3($this.commonStrings.START, $this, 'StoreCategoryFactory(TransformInfoInterface transformInfoInterface)')
        }
        $this.transformInfoInterface = $transformInfoInterface_l
        return $this
    }
    [object] getRootInstance_0() {
        try {
            $categoryPropertiesFactoryInterface = [RootStoreCategoryPropertiesFactory]::new().jinit_RootStoreCategoryPropertiesFactory_1($this.transformInfoInterface)
            return [Category]::new().jinit_Category_1($categoryPropertiesFactoryInterface)
        } catch {
            $jcaughtN70951 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70951, [Exception])) {
                $e = $jcaughtN70951
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().ENTITYFACTORYERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'getInstance(String, int)', $e)
            }
            return $null
            } else {
                throw $jcaughtN70951
            }
        }
        return $null
    }
    [object] getRootInstance_1($categoryPath) {
        try {
            $level = [CategoryUtil]::getPathLevel_1($categoryPath)
            $categoryPropertiesFactoryInterface = [RootStoreCategoryPropertiesFactory]::new().jinit_RootStoreCategoryPropertiesFactory_2($this.transformInfoInterface, $categoryPath)
            return [Category]::new().jinit_Category_2($categoryPropertiesFactoryInterface, $level)
        } catch {
            $jcaughtN71260 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71260, [Exception])) {
                $e = $jcaughtN71260
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().ENTITYFACTORYERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'getInstance(String, int)', $e)
            }
            return $null
            } else {
                throw $jcaughtN71260
            }
        }
        return $null
    }
    [object] getRootInstanceFromNode_1($node) {
        try {
            $categoryPropertiesFactoryInterface = [RootStoreCategoryPropertiesFactory]::new().jinit_RootStoreCategoryPropertiesFactory_2($this.transformInfoInterface, $node)
            $categoryPath = [AbPath]::new().jinit_AbPath_2([CategoryUtil]::getNameFromNode_1($node), [StringUtil]::getInstance_0().EMPTY_STRING)
            $level = [CategoryUtil]::getPathLevel_1($categoryPath)
            return [Category]::new().jinit_Category_2($categoryPropertiesFactoryInterface, $level)
        } catch {
            $jcaughtN71652 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71652, [Exception])) {
                $e = $jcaughtN71652
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().ENTITYFACTORYERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'getInstance(String, int)', $e)
            }
            return $null
            } else {
                throw $jcaughtN71652
            }
        }
        return $null
    }
}


