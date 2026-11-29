# Generated Code Do Not Modify
# package taghelpers

class StoreTagWorkFlowHelperFactory : TagHelperFactory {
    [object] $logUtil = $null

    [void] initFields_StoreTagWorkFlowHelperFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_StoreTagWorkFlowHelperFactory_0() {
        $this.jinit_TagHelperFactory_0()
        $this.initFields_StoreTagWorkFlowHelperFactory()
        return $this
    }
    [object] getInstance_2($hashMap, $pageContext) {
        try {
            return [StoreTagWorkFlowHelper]::new().jinit_StoreTagWorkFlowHelper_2($hashMap, $pageContext)
        } catch {
            $jcaughtN68631 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68631, [Exception])) {
                $e = $jcaughtN68631
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORYERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.GET_INSTANCE, $e)
            }
            return $null
            } else {
                throw $jcaughtN68631
            }
        }
        return $null
    }
}


