# Generated Code Do Not Modify
# package org.allbinary.business.context.modules.storefront

class StoreFrontFactory : JObject {

    [void] initFields_StoreFrontFactory() {
    }
    [object] jinit_StoreFrontFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_StoreFrontFactory()
        return $this
    }
    static [object] getInstance_1($storeName) {
        $logUtil = [LogUtil]::getInstance_0()
        try {
            $storeFronts = [StoreFrontsEntityFactory]::getInstance_0().getStoreFrontsEntityInstance_0()
            return $storeFronts.getStoreFrontInterface_1($storeName)
        } catch {
            $jcaughtN72615 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72615, [Exception])) {
                $e = $jcaughtN72615
            $commonStrings = [CommonStrings]::getInstance_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().FACTORYERROR)) {
                $logUtil.put_4($commonStrings.EXCEPTION, 'StoreFrontFactory', $commonStrings.GET_INSTANCE, $e)
            }
            return $null
            } else {
                throw $jcaughtN72615
            }
        }
        return $null
    }
}


