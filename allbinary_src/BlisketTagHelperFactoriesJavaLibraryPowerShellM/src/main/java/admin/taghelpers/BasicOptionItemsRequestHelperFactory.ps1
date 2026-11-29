# Generated Code Do Not Modify
# package admin.taghelpers

class BasicOptionItemsRequestHelperFactory : TagHelperFactory {
    [object] $logUtil = $null

    [void] initFields_BasicOptionItemsRequestHelperFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_BasicOptionItemsRequestHelperFactory_0() {
        $this.jinit_TagHelperFactory_0()
        $this.initFields_BasicOptionItemsRequestHelperFactory()
        return $this
    }
    [object] getInstance_2($hashMap, $pageContext) {
        try {
            return [BasicOptionItemsRequestHelper]::new().jinit_BasicOptionItemsRequestHelper_2($hashMap, $pageContext)
        } catch {
            $jcaughtN68746 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68746, [Exception])) {
                $e = $jcaughtN68746
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORYERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.GET_INSTANCE, $e)
            }
            return $null
            } else {
                throw $jcaughtN68746
            }
        }
        return $null
    }
}


