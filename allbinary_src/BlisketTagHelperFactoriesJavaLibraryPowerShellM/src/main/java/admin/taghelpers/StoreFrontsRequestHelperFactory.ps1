# Generated Code Do Not Modify
# package admin.taghelpers

class StoreFrontsRequestHelperFactory : TagHelperFactory {
    [object] $logUtil = $null

    [void] initFields_StoreFrontsRequestHelperFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_StoreFrontsRequestHelperFactory_0() {
        $this.jinit_TagHelperFactory_0()
        $this.initFields_StoreFrontsRequestHelperFactory()
        return $this
    }
    [object] getInstance_2($hashMap, $pageContext) {
        try {
            return [StoreFrontsRequestHelper]::new().jinit_StoreFrontsRequestHelper_2($hashMap, $pageContext)
        } catch {
            $jcaughtN69333 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69333, [Exception])) {
                $e = $jcaughtN69333
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORYERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.GET_INSTANCE, $e)
            }
            return $null
            } else {
                throw $jcaughtN69333
            }
        }
        return $null
    }
}


