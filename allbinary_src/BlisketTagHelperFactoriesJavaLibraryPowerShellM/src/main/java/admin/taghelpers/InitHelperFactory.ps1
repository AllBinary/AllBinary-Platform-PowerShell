# Generated Code Do Not Modify
# package admin.taghelpers

class InitHelperFactory : TagHelperFactory {
    [object] $logUtil = $null

    [void] initFields_InitHelperFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_InitHelperFactory_0() {
        $this.jinit_TagHelperFactory_0()
        $this.initFields_InitHelperFactory()
        return $this
    }
    [object] getInstance_2($hashMap, $pageContext) {
        try {
            return [InitHelper]::new().jinit_InitHelper_2($hashMap, $pageContext)
        } catch {
            $jcaughtN68515 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68515, [Exception])) {
                $e = $jcaughtN68515
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORYERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.GET_INSTANCE, $e)
            }
            return $null
            } else {
                throw $jcaughtN68515
            }
        }
        return $null
    }
}


