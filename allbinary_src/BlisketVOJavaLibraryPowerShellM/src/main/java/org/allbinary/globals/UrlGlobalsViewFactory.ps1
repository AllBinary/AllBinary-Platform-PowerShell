# Generated Code Do Not Modify
# package org.allbinary.globals

class UrlGlobalsViewFactory : JObject {

    [void] initFields_UrlGlobalsViewFactory() {
    }
    [object] jinit_UrlGlobalsViewFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_UrlGlobalsViewFactory()
        return $this
    }
    static [object] getInstance_0() {
        $logUtil = [LogUtil]::getInstance_0()
        try {
            return [UrlGlobalsView]::new().jinit_UrlGlobalsView_0()
        } catch {
            $jcaughtN68380 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68380, [Exception])) {
                $e = $jcaughtN68380
            $commonStrings = [CommonStrings]::getInstance_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().FACTORYERROR)) {
                $logUtil.put_4($commonStrings.EXCEPTION, 'GlobalsViewFactory', $commonStrings.GET_INSTANCE, $e)
            }
            return $null
            } else {
                throw $jcaughtN68380
            }
        }
        return $null
    }
}


