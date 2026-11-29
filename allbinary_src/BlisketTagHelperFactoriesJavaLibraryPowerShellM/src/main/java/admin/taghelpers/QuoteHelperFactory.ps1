# Generated Code Do Not Modify
# package admin.taghelpers

class QuoteHelperFactory : TagHelperFactory {
    [object] $logUtil = $null

    [void] initFields_QuoteHelperFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_QuoteHelperFactory_0() {
        $this.jinit_TagHelperFactory_0()
        $this.initFields_QuoteHelperFactory()
        return $this
    }
    [object] getInstance_2($hashMap, $pageContext) {
        try {
            return [QuoteHelper]::new().jinit_QuoteHelper_2($hashMap, $pageContext)
        } catch {
            $jcaughtN69307 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69307, [Exception])) {
                $e = $jcaughtN69307
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORYERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.GET_INSTANCE, $e)
            }
            return $null
            } else {
                throw $jcaughtN69307
            }
        }
        return $null
    }
}


