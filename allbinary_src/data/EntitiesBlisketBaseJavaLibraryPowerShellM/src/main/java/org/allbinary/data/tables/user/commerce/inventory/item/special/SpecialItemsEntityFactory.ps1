# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.commerce.inventory.item.special

class SpecialItemsEntityFactory : JObject {
    [object] $logUtil = $null
    static [object] $instance = $null

    static SpecialItemsEntityFactory() {
        [SpecialItemsEntityFactory]::instance = [SpecialItemsEntityFactory]::new().jinit_SpecialItemsEntityFactory_0()
    }

    [void] initFields_SpecialItemsEntityFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [SpecialItemsEntityFactory]::instance
        return $null
    }
    [object] jinit_SpecialItemsEntityFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_SpecialItemsEntityFactory()
        return $this
    }
    [object] getSpecialItemsEntityInstance_0() {
        try {
            return [SpecialItemsEntity]::new().jinit_SpecialItemsEntity_0()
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


