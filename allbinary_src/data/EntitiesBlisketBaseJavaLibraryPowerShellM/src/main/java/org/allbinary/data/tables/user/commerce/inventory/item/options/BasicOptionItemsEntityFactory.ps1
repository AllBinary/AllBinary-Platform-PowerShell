# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.commerce.inventory.item.options

class BasicOptionItemsEntityFactory : JObject {
    [object] $logUtil = $null
    static [object] $instance = $null

    static BasicOptionItemsEntityFactory() {
        [BasicOptionItemsEntityFactory]::instance = [BasicOptionItemsEntityFactory]::new().jinit_BasicOptionItemsEntityFactory_0()
    }

    [void] initFields_BasicOptionItemsEntityFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [BasicOptionItemsEntityFactory]::instance
        return $null
    }
    [object] jinit_BasicOptionItemsEntityFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_BasicOptionItemsEntityFactory()
        return $this
    }
    [object] getBasicOptionItemsEntityInstance_0() {
        try {
            return [BasicOptionItemsEntity]::new().jinit_BasicOptionItemsEntity_0()
        } catch {
            $jcaughtN71302 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71302, [Exception])) {
                $e = $jcaughtN71302
            $commonStrings = [CommonStrings]::getInstance_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().ENTITYFACTORYERROR)) {
                $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.GET_INSTANCE, $e)
            }
            return $null
            } else {
                throw $jcaughtN71302
            }
        }
        return $null
    }
}


