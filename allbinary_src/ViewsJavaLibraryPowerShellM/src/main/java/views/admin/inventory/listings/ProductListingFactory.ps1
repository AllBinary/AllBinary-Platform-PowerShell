# Generated Code Do Not Modify
# package views.admin.inventory.listings

class ProductListingFactory : JObject {

    [void] initFields_ProductListingFactory() {
    }
    [object] jinit_ProductListingFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_ProductListingFactory()
        return $this
    }
    static [object] getInstance_1($searchRequest) {
        $logUtil = [LogUtil]::getInstance_0()
        try {
            return [ProductListing]::new().jinit_ProductListing_1($searchRequest)
        } catch {
            $jcaughtN70450 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70450, [Exception])) {
                $e = $jcaughtN70450
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().FACTORYERROR)) {
                $commonStrings = [CommonStrings]::getInstance_0()
                $logUtil.put_4($commonStrings.EXCEPTION, 'ProductListingFactory', $commonStrings.GET_INSTANCE, $e)
            }
            return $null
            } else {
                throw $jcaughtN70450
            }
        }
        return $null
    }
}


