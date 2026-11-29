# Generated Code Do Not Modify
# package admin.taghelpers

class InventoryRequestHelperFactory : TagHelperFactory {
    [object] $logUtil = $null

    [void] initFields_InventoryRequestHelperFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_InventoryRequestHelperFactory_0() {
        $this.jinit_TagHelperFactory_0()
        $this.initFields_InventoryRequestHelperFactory()
        return $this
    }
    [object] getInstance_2($hashMap, $pageContext) {
        try {
            return [InventoryRequestHelper]::new().jinit_InventoryRequestHelper_2($hashMap, $pageContext)
        } catch {
            $jcaughtN69088 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69088, [Exception])) {
                $e = $jcaughtN69088
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORYERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.GET_INSTANCE, $e)
            }
            return $null
            } else {
                throw $jcaughtN69088
            }
        }
        return $null
    }
}


