# Generated Code Do Not Modify
# package admin.taghelpers

class WorkFlowRequestHelperFactory : TagHelperFactory {
    [object] $logUtil = $null

    [void] initFields_WorkFlowRequestHelperFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_WorkFlowRequestHelperFactory_0() {
        $this.jinit_TagHelperFactory_0()
        $this.initFields_WorkFlowRequestHelperFactory()
        return $this
    }
    [object] getInstance_2($hashMap, $pageContext) {
        try {
            return [WorkFlowHelper]::new().jinit_WorkFlowHelper_2($hashMap, $pageContext)
        } catch {
            $jcaughtN68557 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68557, [Exception])) {
                $e = $jcaughtN68557
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORYERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.GET_INSTANCE, $e)
            }
            return $null
            } else {
                throw $jcaughtN68557
            }
        }
        return $null
    }
}


