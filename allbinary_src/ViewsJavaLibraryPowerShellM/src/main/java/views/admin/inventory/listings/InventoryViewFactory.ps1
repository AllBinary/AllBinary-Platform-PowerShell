# Generated Code Do Not Modify
# package views.admin.inventory.listings

class InventoryViewFactory : JObject {

    [void] initFields_InventoryViewFactory() {
    }
    [object] jinit_InventoryViewFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_InventoryViewFactory()
        return $this
    }
    static [object] getInstance_1($searchRequest) {
        $logUtil = [LogUtil]::getInstance_0()
        try {
            return [InventorySearch]::new().jinit_InventorySearch_1($searchRequest)
        } catch {
            $jcaughtN69565 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69565, [Exception])) {
                $e = $jcaughtN69565
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORYERROR)) {
                $commonStrings = [CommonStrings]::getInstance_0()
                $logUtil.put_4($commonStrings.EXCEPTION, 'InventoryViewFactory', 'getInstance(SearchRequest)', $e)
            }
            return $null
            } else {
                throw $jcaughtN69565
            }
        }
        return $null
    }
}


