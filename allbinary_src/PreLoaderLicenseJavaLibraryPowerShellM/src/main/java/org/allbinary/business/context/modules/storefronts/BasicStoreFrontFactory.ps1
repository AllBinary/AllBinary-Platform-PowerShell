# Generated Code Do Not Modify
# package org.allbinary.business.context.modules.storefronts

class BasicStoreFrontFactory : JObject {
    [object] $logUtil = $null
    static [object] $instance = $null

    static BasicStoreFrontFactory() {
        [BasicStoreFrontFactory]::instance = [BasicStoreFrontFactory]::new().jinit_BasicStoreFrontFactory_0()
    }

    [void] initFields_BasicStoreFrontFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [BasicStoreFrontFactory]::instance
        return $null
    }
    [object] jinit_BasicStoreFrontFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_BasicStoreFrontFactory()
        return $this
    }
    [object] getInstance_1($storeName) {
        try {
            $storeFronts = [BasicStoreFrontsEntity]::new().jinit_BasicStoreFrontsEntity_0()
            return $storeFronts.getStoreFrontInterface_1($storeName)
        } catch {
            $jcaughtN70839 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70839, [Exception])) {
                $e = $jcaughtN70839
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().FACTORYERROR)) {
                $commonStrings = [CommonStrings]::getInstance_0()
                $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.GET_INSTANCE, $e)
            }
            return $null
            } else {
                throw $jcaughtN70839
            }
        }
        return $null
    }
}


