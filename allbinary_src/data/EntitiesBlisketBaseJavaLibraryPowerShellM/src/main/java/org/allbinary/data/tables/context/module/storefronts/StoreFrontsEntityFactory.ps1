# Generated Code Do Not Modify
# package org.allbinary.data.tables.context.module.storefronts

class StoreFrontsEntityFactory : JObject {
    [object] $logUtil = $null
    static [object] $instance = $null

    static StoreFrontsEntityFactory() {
        [StoreFrontsEntityFactory]::instance = [StoreFrontsEntityFactory]::new().jinit_StoreFrontsEntityFactory_0()
    }

    [void] initFields_StoreFrontsEntityFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [StoreFrontsEntityFactory]::instance
        return $null
    }
    [object] jinit_StoreFrontsEntityFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_StoreFrontsEntityFactory()
        return $this
    }
    [object] getStoreFrontsEntityInstance_0() {
        try {
            return [StoreFrontsEntity]::new().jinit_StoreFrontsEntity_0()
        } catch {
            $jcaughtN72245 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72245, [Exception])) {
                $e = $jcaughtN72245
            $commonStrings = [CommonStrings]::getInstance_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().ENTITYFACTORYERROR)) {
                $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.GET_INSTANCE, $e)
            }
            return $null
            } else {
                throw $jcaughtN72245
            }
        }
        return $null
    }
}


