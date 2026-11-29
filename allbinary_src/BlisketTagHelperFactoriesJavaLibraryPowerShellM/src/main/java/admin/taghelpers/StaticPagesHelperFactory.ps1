# Generated Code Do Not Modify
# package admin.taghelpers

class StaticPagesHelperFactory : TagHelperFactory {
    [object] $logUtil = $null

    [void] initFields_StaticPagesHelperFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_StaticPagesHelperFactory_0() {
        $this.jinit_TagHelperFactory_0()
        $this.initFields_StaticPagesHelperFactory()
        return $this
    }
    [object] getInstance_2($hashMap, $pageContext) {
        try {
            return [StaticPagesHelper]::new().jinit_StaticPagesHelper_2($hashMap, $pageContext)
        } catch {
            $jcaughtN68547 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68547, [Exception])) {
                $e = $jcaughtN68547
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORYERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.GET_INSTANCE, $e)
            }
            return $null
            } else {
                throw $jcaughtN68547
            }
        }
        return $null
    }
}


