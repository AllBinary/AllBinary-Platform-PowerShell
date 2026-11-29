# Generated Code Do Not Modify
# package org.allbinary.business.category.properties

class CategoryPropertiesFactory : JObject {
    static [string] $jinterfaces = ' CategoryPropertiesFactoryInterface '
    [object] $logUtil = $null
    [object] $categoryPropertiesInterface = $null

    [void] initFields_CategoryPropertiesFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_CategoryPropertiesFactory_1([string]$name) {
        $this.jinit_JObject_0()
        $this.initFields_CategoryPropertiesFactory()
        $this.categoryPropertiesInterface = [CategoryProperties]::new().jinit_CategoryProperties_1($name)
        return $this
    }
    [object] jinit_CategoryPropertiesFactory_1([object]$node) {
        $this.jinit_JObject_0()
        $this.initFields_CategoryPropertiesFactory()
        $this.categoryPropertiesInterface = [CategoryProperties]::new().jinit_CategoryProperties_1($node)
        return $this
    }
    [object] jinit_CategoryPropertiesFactory_1([object]$categoryPropertiesHashMap) {
        $this.jinit_JObject_0()
        $this.initFields_CategoryPropertiesFactory()
        $this.categoryPropertiesInterface = [CategoryProperties]::new().jinit_CategoryProperties_1($categoryPropertiesHashMap)
        return $this
    }
    [object] getInstance_0() {
        try {
            return $this.categoryPropertiesInterface
        } catch {
            $jcaughtN69595 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69595, [Exception])) {
                $e = $jcaughtN69595
            $commonStrings = [CommonStrings]::getInstance_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().ENTITYFACTORYERROR)) {
                $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.GET_INSTANCE, $e)
            }
            return $null
            } else {
                throw $jcaughtN69595
            }
        }
        return $null
    }
}


