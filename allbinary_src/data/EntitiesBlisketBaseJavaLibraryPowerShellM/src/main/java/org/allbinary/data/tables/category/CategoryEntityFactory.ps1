# Generated Code Do Not Modify
# package org.allbinary.data.tables.category

class CategoryEntityFactory : JObject {
    [object] $logUtil = $null
    static [object] $instance = $null

    static CategoryEntityFactory() {
        [CategoryEntityFactory]::instance = [CategoryEntityFactory]::new().jinit_CategoryEntityFactory_0()
    }

    [void] initFields_CategoryEntityFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [CategoryEntityFactory]::instance
        return $null
    }
    [object] jinit_CategoryEntityFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_CategoryEntityFactory()
        return $this
    }
    [object] getCategoryEntityInstance_0() {
        try {
            return [CategoryEntity]::new().jinit_CategoryEntity_0()
        } catch {
            $jcaughtN71122 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71122, [Exception])) {
                $e = $jcaughtN71122
            $commonStrings = [CommonStrings]::getInstance_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().ENTITYFACTORYERROR)) {
                $this.logUtil.put_4($commonStrings.EXCEPTION, $this, 'getCategoryEntityInstance()', $e)
            }
            return $null
            } else {
                throw $jcaughtN71122
            }
        }
        return $null
    }
}


