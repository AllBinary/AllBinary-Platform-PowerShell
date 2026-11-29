# Generated Code Do Not Modify
# package admin.taghelpers

class BasicGroupItemsRequestHelperFactory : TagHelperFactory {
    [object] $logUtil = $null

    [void] initFields_BasicGroupItemsRequestHelperFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_BasicGroupItemsRequestHelperFactory_0() {
        $this.jinit_TagHelperFactory_0()
        $this.initFields_BasicGroupItemsRequestHelperFactory()
        return $this
    }
    [object] getInstance_2($hashMap, $pageContext) {
        try {
            return [BasicGroupItemsRequestHelper]::new().jinit_BasicGroupItemsRequestHelper_2($hashMap, $pageContext)
        } catch {
            $jcaughtN68771 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68771, [Exception])) {
                $e = $jcaughtN68771
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORYERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.GET_INSTANCE, $e)
            }
            return $null
            } else {
                throw $jcaughtN68771
            }
        }
        return $null
    }
}


