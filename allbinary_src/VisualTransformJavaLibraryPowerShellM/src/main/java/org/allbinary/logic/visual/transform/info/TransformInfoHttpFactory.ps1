# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info

class TransformInfoHttpFactory : JObject {

    [void] initFields_TransformInfoHttpFactory() {
    }
    [object] jinit_TransformInfoHttpFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_TransformInfoHttpFactory()
        return $this
    }
    static [object] getInstance_2($propertiesHashMap, $pageContext) {
        $logUtil = [LogUtil]::getInstance_0()
        try {
            $weblisketSession = [WeblisketSession]::new().jinit_WeblisketSession_2($propertiesHashMap, $pageContext)
            if ((-not [StringValidationUtil]::getInstance_0().isEmpty_1($weblisketSession.getStoreName_0()))) {
                $storeFrontInterface = [StoreFrontFactory]::getInstance_1($weblisketSession.getStoreName_0())
                if ((-not [JR]::isNull($storeFrontInterface))) {
                    return [TransformInfoHttpStore]::new().jinit_TransformInfoHttpStore_3($storeFrontInterface, $propertiesHashMap, $pageContext)
                } else {
                    throw [JR]::throwable([Exception]::new().jinit_Exception_1(('No StoreFront with: ' + $weblisketSession.getStoreName_0())))
                }
            } else {
                return [TransformInfoHttpContext]::new().jinit_TransformInfoHttpContext_2($propertiesHashMap, $pageContext)
            }
        } catch {
            $jcaughtN71633 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71633, [Exception])) {
                $e = $jcaughtN71633
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORYERROR)) {
                $commonStrings = [CommonStrings]::getInstance_0()
                $logUtil.put_4($commonStrings.EXCEPTION, 'TransformInfoFactory', $commonStrings.GET_INSTANCE, $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN71633
            }
        }
        return $null
    }
}


