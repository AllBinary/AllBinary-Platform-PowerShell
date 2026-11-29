# Generated Code Do Not Modify
# package taghelpers

class InventoryHelperFactory : JObject {
    [object] $logUtil = $null

    [void] initFields_InventoryHelperFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_InventoryHelperFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_InventoryHelperFactory()
        return $this
    }
    [object] getInstance_2($hashMap, $pageContext) {
        try {
            return [InventoryHelper]::new().jinit_InventoryHelper_2($hashMap, $pageContext)
        } catch {
            $jcaughtN69437 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69437, [Exception])) {
                $e = $jcaughtN69437
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORYERROR)) {
                $commonStrings = [CommonStrings]::getInstance_0()
                $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.GET_INSTANCE, $e)
            }
            return $null
            } else {
                throw $jcaughtN69437
            }
        }
        return $null
    }
}


