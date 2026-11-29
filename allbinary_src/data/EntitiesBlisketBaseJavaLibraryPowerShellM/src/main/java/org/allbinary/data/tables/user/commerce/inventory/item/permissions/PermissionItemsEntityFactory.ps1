# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.commerce.inventory.item.permissions

class PermissionItemsEntityFactory : JObject {
    [object] $logUtil = $null
    static [object] $instance = $null

    static PermissionItemsEntityFactory() {
        [PermissionItemsEntityFactory]::instance = [PermissionItemsEntityFactory]::new().jinit_PermissionItemsEntityFactory_0()
    }

    [void] initFields_PermissionItemsEntityFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [PermissionItemsEntityFactory]::instance
        return $null
    }
    [object] jinit_PermissionItemsEntityFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_PermissionItemsEntityFactory()
        return $this
    }
    static [object] getPermissionItemsEntityInstance_0() {
        $logUtil_l = [LogUtil]::getInstance_0()
        try {
            return [PermissionItemsEntity]::new().jinit_PermissionItemsEntity_0()
        } catch {
            $jcaughtN71352 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71352, [Exception])) {
                $e = $jcaughtN71352
            $commonStrings = [CommonStrings]::getInstance_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().ENTITYFACTORYERROR)) {
                $logUtil_l.put_4($commonStrings.EXCEPTION, 'PermissionItemsEntityFactory', $commonStrings.GET_INSTANCE, $e)
            }
            return $null
            } else {
                throw $jcaughtN71352
            }
        }
        return $null
    }
}


