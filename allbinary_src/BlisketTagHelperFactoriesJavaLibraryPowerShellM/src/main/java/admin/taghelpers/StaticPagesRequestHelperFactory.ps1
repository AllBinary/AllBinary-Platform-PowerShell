# Generated Code Do Not Modify
# package admin.taghelpers

class StaticPagesRequestHelperFactory : TagHelperFactory {
    [object] $logUtil = $null

    [void] initFields_StaticPagesRequestHelperFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_StaticPagesRequestHelperFactory_0() {
        $this.jinit_TagHelperFactory_0()
        $this.initFields_StaticPagesRequestHelperFactory()
        return $this
    }
    [object] getInstance_2($hashMap, $pageContext) {
        try {
            return [StaticPagesRequestHelper]::new().jinit_StaticPagesRequestHelper_2($hashMap, $pageContext)
        } catch {
            $jcaughtN68835 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68835, [Exception])) {
                $e = $jcaughtN68835
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORYERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.GET_INSTANCE, $e)
            }
            return $null
            } else {
                throw $jcaughtN68835
            }
        }
        return $null
    }
}


