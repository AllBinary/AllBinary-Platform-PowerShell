# Generated Code Do Not Modify
# package org.allbinary.business.context.modules.storefront

class StoreFrontViewFactory : JObject {
    [object] $logUtil = $null

    [void] initFields_StoreFrontViewFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_StoreFrontViewFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_StoreFrontViewFactory()
        return $this
    }
    static [object] getInstance_1($storeName) {
        $logUtil_l = [LogUtil]::getInstance_0()
        try {
            $storeFronts = [StoreFrontsEntityFactory]::getInstance_0().getStoreFrontsEntityInstance_0()
            return [StoreFrontView]::new().jinit_StoreFrontView_1($storeFronts.getStoreFrontInterface_1($storeName))
        } catch {
            $jcaughtN72528 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72528, [Exception])) {
                $e = $jcaughtN72528
            $commonStrings = [CommonStrings]::getInstance_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().FACTORYERROR)) {
                $logUtil_l.put_4($commonStrings.EXCEPTION, 'StoreFrontFactory', $commonStrings.GET_INSTANCE, $e)
            }
            return $null
            } else {
                throw $jcaughtN72528
            }
        }
        return $null
    }
}


