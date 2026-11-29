# Generated Code Do Not Modify
# package org.allbinary.business.category.properties.root.store.theme

class RootStoreThemeCategoryPropertiesFactory : JObject {
    static [string] $jinterfaces = ' CategoryPropertiesFactoryInterface '
    [object] $logUtil = $null
    [object] $categoryPropertiesInterface = $null

    [void] initFields_RootStoreThemeCategoryPropertiesFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_RootStoreThemeCategoryPropertiesFactory_1($transformInfoInterface) {
        $this.jinit_JObject_0()
        $this.initFields_RootStoreThemeCategoryPropertiesFactory()
        $this.categoryPropertiesInterface = [RootStoreThemeCategoryProperties]::new().jinit_RootStoreThemeCategoryProperties_1($transformInfoInterface)
        return $this
    }
    [object] jinit_RootStoreThemeCategoryPropertiesFactory_2([object]$transformInfoInterface, [object]$abPath) {
        $this.jinit_JObject_0()
        $this.initFields_RootStoreThemeCategoryPropertiesFactory()
        $this.categoryPropertiesInterface = [RootStoreThemeCategoryProperties]::new().jinit_RootStoreThemeCategoryProperties_2($transformInfoInterface, $abPath)
        return $this
    }
    [object] jinit_RootStoreThemeCategoryPropertiesFactory_2([object]$transformInfoInterface, [object]$node) {
        $this.jinit_JObject_0()
        $this.initFields_RootStoreThemeCategoryPropertiesFactory()
        $this.categoryPropertiesInterface = [RootStoreThemeCategoryProperties]::new().jinit_RootStoreThemeCategoryProperties_2($transformInfoInterface, $node)
        return $this
    }
    [object] jinit_RootStoreThemeCategoryPropertiesFactory_2([object]$transformInfoInterface, [object]$categoryPropertiesHashMap) {
        $this.jinit_JObject_0()
        $this.initFields_RootStoreThemeCategoryPropertiesFactory()
        $this.categoryPropertiesInterface = [RootStoreThemeCategoryProperties]::new().jinit_RootStoreThemeCategoryProperties_2($transformInfoInterface, $categoryPropertiesHashMap)
        return $this
    }
    [object] getInstance_0() {
        try {
            return $this.categoryPropertiesInterface
        } catch {
            $jcaughtN70495 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70495, [Exception])) {
                $e = $jcaughtN70495
            $commonStrings = [CommonStrings]::getInstance_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().ENTITYFACTORYERROR)) {
                $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.GET_INSTANCE, $e)
            }
            return $null
            } else {
                throw $jcaughtN70495
            }
        }
        return $null
    }
}


