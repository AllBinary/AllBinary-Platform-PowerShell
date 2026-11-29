# Generated Code Do Not Modify
# package admin.taghelpers

class UpdateOrderHelperFactory : TagHelperFactory {
    [object] $logUtil = $null

    [void] initFields_UpdateOrderHelperFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_UpdateOrderHelperFactory_0() {
        $this.jinit_TagHelperFactory_0()
        $this.initFields_UpdateOrderHelperFactory()
        return $this
    }
    [object] getInstance_2($hashMap, $pageContext) {
        try {
            return [UpdateOrderHelper]::new().jinit_UpdateOrderHelper_2($hashMap, $pageContext)
        } catch {
            $jcaughtN68639 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68639, [Exception])) {
                $e = $jcaughtN68639
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORYERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.GET_INSTANCE, $e)
            }
            return $null
            } else {
                throw $jcaughtN68639
            }
        }
        return $null
    }
}


