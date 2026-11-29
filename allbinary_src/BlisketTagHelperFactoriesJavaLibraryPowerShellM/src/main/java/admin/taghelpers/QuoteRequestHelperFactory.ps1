# Generated Code Do Not Modify
# package admin.taghelpers

class QuoteRequestHelperFactory : TagHelperFactory {
    [object] $logUtil = $null

    [void] initFields_QuoteRequestHelperFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_QuoteRequestHelperFactory_0() {
        $this.jinit_TagHelperFactory_0()
        $this.initFields_QuoteRequestHelperFactory()
        return $this
    }
    [object] getInstance_2($hashMap, $pageContext) {
        try {
            return [QuoteRequestHelper]::new().jinit_QuoteRequestHelper_2($hashMap, $pageContext)
        } catch {
            $jcaughtN69474 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69474, [Exception])) {
                $e = $jcaughtN69474
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORYERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.GET_INSTANCE, $e)
            }
            return $null
            } else {
                throw $jcaughtN69474
            }
        }
        return $null
    }
}


