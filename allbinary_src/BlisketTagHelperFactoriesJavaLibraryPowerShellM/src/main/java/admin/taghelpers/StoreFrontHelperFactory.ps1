# Generated Code Do Not Modify
# package admin.taghelpers

class StoreFrontHelperFactory : TagHelperFactory {
    [object] $logUtil = $null

    [void] initFields_StoreFrontHelperFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_StoreFrontHelperFactory_0() {
        $this.jinit_TagHelperFactory_0()
        $this.initFields_StoreFrontHelperFactory()
        return $this
    }
    [object] getInstance_2($hashMap, $pageContext) {
        try {
            return [StoreFrontHelper]::new().jinit_StoreFrontHelper_2($hashMap, $pageContext)
        } catch {
            $jcaughtN68871 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68871, [Exception])) {
                $e = $jcaughtN68871
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORYERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.GET_INSTANCE, $e)
            }
            return $null
            } else {
                throw $jcaughtN68871
            }
        }
        return $null
    }
}


