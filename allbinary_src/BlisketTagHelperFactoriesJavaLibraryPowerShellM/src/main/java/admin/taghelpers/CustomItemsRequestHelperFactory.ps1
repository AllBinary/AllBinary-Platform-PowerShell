# Generated Code Do Not Modify
# package admin.taghelpers

class CustomItemsRequestHelperFactory : TagHelperFactory {
    [object] $logUtil = $null

    [void] initFields_CustomItemsRequestHelperFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_CustomItemsRequestHelperFactory_0() {
        $this.jinit_TagHelperFactory_0()
        $this.initFields_CustomItemsRequestHelperFactory()
        return $this
    }
    [object] getInstance_2($hashMap, $pageContext) {
        try {
            return [CustomItemsRequestHelper]::new().jinit_CustomItemsRequestHelper_2($hashMap, $pageContext)
        } catch {
            $jcaughtN68731 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68731, [Exception])) {
                $e = $jcaughtN68731
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORYERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.GET_INSTANCE, $e)
            }
            return $null
            } else {
                throw $jcaughtN68731
            }
        }
        return $null
    }
}


