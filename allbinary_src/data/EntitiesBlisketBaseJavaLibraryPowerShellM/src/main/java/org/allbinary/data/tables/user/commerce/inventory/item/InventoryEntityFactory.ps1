# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.commerce.inventory.item

class InventoryEntityFactory : JObject {
    [object] $logUtil = $null
    static [object] $instance = $null

    static InventoryEntityFactory() {
        [InventoryEntityFactory]::instance = [InventoryEntityFactory]::new().jinit_InventoryEntityFactory_0()
    }

    [void] initFields_InventoryEntityFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [InventoryEntityFactory]::instance
        return $null
    }
    [object] jinit_InventoryEntityFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_InventoryEntityFactory()
        return $this
    }
    [object] getInventoryEntityInstance_0() {
        try {
            return [InventoryEntity]::new().jinit_InventoryEntity_0()
        } catch {
            $jcaughtN71727 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71727, [Exception])) {
                $e = $jcaughtN71727
            $commonStrings = [CommonStrings]::getInstance_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().ENTITYFACTORYERROR)) {
                $this.logUtil.put_4($commonStrings.EXCEPTION, $this, 'getInventoryEntityInstance()', $e)
            }
            return $null
            } else {
                throw $jcaughtN71727
            }
        }
        return $null
    }
}


