# Generated Code Do Not Modify
# package org.allbinary.business.category

class CategoryAbstractFactory : JObject {
    static [string] $jinterfaces = ' CategoryFactoryInterface '
    [object] $logUtil = $null
    [object] $commonStrings = $null

    [void] initFields_CategoryAbstractFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_CategoryAbstractFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_CategoryAbstractFactory()
        return $this
    }
    [object] getRootInstance_0() {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    [object] getRootInstance_1($categoryAbPath) {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    [object] getRootInstanceFromNode_1($node) {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    [object] getInstance_1([string]$categoryName) {
        try {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().CATEGORY)) {
                $this.logUtil.putF_3($this.commonStrings.START, $this, 'getInstance(String)')
            }
            $categoryPropertiesFactoryInterface = [CategoryPropertiesFactory]::new().jinit_CategoryPropertiesFactory_1($categoryName)
            return [Category]::new().jinit_Category_1($categoryPropertiesFactoryInterface)
        } catch {
            $jcaughtN70409 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70409, [Exception])) {
                $e = $jcaughtN70409
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().ENTITYFACTORYERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'getInstance(String, int)', $e)
            }
            return $null
            } else {
                throw $jcaughtN70409
            }
        }
        return $null
    }
    [object] getInstance_3([object]$rootCategoryInterface, [object]$parentCategoryInterface, [string]$categoryName) {
        try {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().CATEGORY)) {
                $this.logUtil.putF_3($this.commonStrings.START, $this, 'getInstance(CategoryInterface, CategoryInterface, String)')
            }
            $categoryPropertiesFactoryInterface = [CategoryPropertiesFactory]::new().jinit_CategoryPropertiesFactory_1($categoryName)
            return [Category]::new().jinit_Category_3($rootCategoryInterface, $parentCategoryInterface, $categoryPropertiesFactoryInterface)
        } catch {
            $jcaughtN70849 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70849, [Exception])) {
                $e = $jcaughtN70849
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().ENTITYFACTORYERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'getInstance(CategoryInterface, CategoryInterface , String, int)', $e)
            }
            return $null
            } else {
                throw $jcaughtN70849
            }
        }
        return $null
    }
    [object] getInstance_1([object]$node) {
        try {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().CATEGORY)) {
                $this.logUtil.putF_3($this.commonStrings.START, $this, 'getInstance(Node)')
            }
            $categoryPropertiesFactoryInterface = [CategoryPropertiesFactory]::new().jinit_CategoryPropertiesFactory_1($node)
            return [Category]::new().jinit_Category_1($categoryPropertiesFactoryInterface)
        } catch {
            $jcaughtN71339 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71339, [Exception])) {
                $e = $jcaughtN71339
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().ENTITYFACTORYERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'getInstance(Node, int)', $e)
            }
            return $null
            } else {
                throw $jcaughtN71339
            }
        }
        return $null
    }
    [object] getInstance_3([object]$rootCategoryInterface, [object]$parentCategoryInterface, [object]$node) {
        try {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().CATEGORY)) {
                $this.logUtil.putF_3($this.commonStrings.START, $this, 'getInstance(CategoryInterface, CategoryInterface, Node)')
            }
            $categoryPropertiesFactoryInterface = [CategoryPropertiesFactory]::new().jinit_CategoryPropertiesFactory_1($node)
            return [Category]::new().jinit_Category_3($rootCategoryInterface, $parentCategoryInterface, $categoryPropertiesFactoryInterface)
        } catch {
            $jcaughtN71775 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71775, [Exception])) {
                $e = $jcaughtN71775
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().ENTITYFACTORYERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'getInstance(CategoryInterface, CategoryInterface, Node, int)', $e)
            }
            return $null
            } else {
                throw $jcaughtN71775
            }
        }
        return $null
    }
    [object] getInstance_3([object]$rootCategoryInterface, [object]$parentCategoryInterface, [object]$categoryPropertiesHashMap) {
        try {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().CATEGORY)) {
                $this.logUtil.putF_3($this.commonStrings.START, $this, 'getInstance(CategoryInterface, CategoryInterface, HashMap)')
            }
            $categoryPropertiesFactoryInterface = [CategoryPropertiesFactory]::new().jinit_CategoryPropertiesFactory_1($categoryPropertiesHashMap)
            return [Category]::new().jinit_Category_3($rootCategoryInterface, $parentCategoryInterface, $categoryPropertiesFactoryInterface)
        } catch {
            $jcaughtN72262 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72262, [Exception])) {
                $e = $jcaughtN72262
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().CATEGORYERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'getInstance(CategoryInterface, CategoryInterface, HashMap)', $e)
            }
            return $null
            } else {
                throw $jcaughtN72262
            }
        }
        return $null
    }
}


