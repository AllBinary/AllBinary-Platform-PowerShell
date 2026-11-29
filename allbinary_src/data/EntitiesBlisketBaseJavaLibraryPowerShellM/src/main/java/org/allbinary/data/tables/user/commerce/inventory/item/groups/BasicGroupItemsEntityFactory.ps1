# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.commerce.inventory.item.groups

class BasicGroupItemsEntityFactory : JObject {
    [object] $logUtil = $null
    static [object] $instance = $null

    static BasicGroupItemsEntityFactory() {
        [BasicGroupItemsEntityFactory]::instance = [BasicGroupItemsEntityFactory]::new().jinit_BasicGroupItemsEntityFactory_0()
    }

    [void] initFields_BasicGroupItemsEntityFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [BasicGroupItemsEntityFactory]::instance
        return $null
    }
    [object] jinit_BasicGroupItemsEntityFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_BasicGroupItemsEntityFactory()
        return $this
    }
    [object] getBasicGroupItemsEntityInstance_0() {
        try {
            return [BasicGroupItemsEntity]::new().jinit_BasicGroupItemsEntity_0()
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


