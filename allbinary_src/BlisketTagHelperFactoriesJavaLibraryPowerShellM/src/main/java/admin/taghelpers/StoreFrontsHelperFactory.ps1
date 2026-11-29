# Generated Code Do Not Modify
# package admin.taghelpers

class StoreFrontsHelperFactory : TagHelperFactory {
    [object] $logUtil = $null

    [void] initFields_StoreFrontsHelperFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_StoreFrontsHelperFactory_0() {
        $this.jinit_TagHelperFactory_0()
        $this.initFields_StoreFrontsHelperFactory()
        return $this
    }
    [object] getInstance_2($hashMap, $pageContext) {
        try {
            return [StoreFrontsHelper]::new().jinit_StoreFrontsHelper_2($hashMap, $pageContext)
        } catch {
            $jcaughtN68672 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68672, [Exception])) {
                $e = $jcaughtN68672
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORYERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.GET_INSTANCE, $e)
            }
            return $null
            } else {
                throw $jcaughtN68672
            }
        }
        return $null
    }
}


