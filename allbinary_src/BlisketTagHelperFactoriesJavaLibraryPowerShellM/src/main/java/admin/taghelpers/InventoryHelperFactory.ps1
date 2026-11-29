# Generated Code Do Not Modify
# package admin.taghelpers

class InventoryHelperFactory : TagHelperFactory {
    [object] $logUtil = $null

    [void] initFields_InventoryHelperFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_InventoryHelperFactory_0() {
        $this.jinit_TagHelperFactory_0()
        $this.initFields_InventoryHelperFactory()
        return $this
    }
    [object] getInstance_2($hashMap, $pageContext) {
        try {
            return [InventoryHelper]::new().jinit_InventoryHelper_2($hashMap, $pageContext)
        } catch {
            $jcaughtN69386 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69386, [Exception])) {
                $e = $jcaughtN69386
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORYERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.GET_INSTANCE, $e)
            }
            return $null
            } else {
                throw $jcaughtN69386
            }
        }
        return $null
    }
}


