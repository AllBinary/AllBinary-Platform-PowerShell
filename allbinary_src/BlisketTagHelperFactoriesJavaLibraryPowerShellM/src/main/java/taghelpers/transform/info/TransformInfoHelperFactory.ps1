# Generated Code Do Not Modify
# package taghelpers.transform.info

class TransformInfoHelperFactory : TagHelperFactory {
    [object] $logUtil = $null

    [void] initFields_TransformInfoHelperFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_TransformInfoHelperFactory_0() {
        $this.jinit_TagHelperFactory_0()
        $this.initFields_TransformInfoHelperFactory()
        return $this
    }
    [object] getInstance_2($hashMap, $pageContext) {
        try {
            return [TransformInfoHelper]::new().jinit_TransformInfoHelper_2($hashMap, $pageContext)
        } catch {
            $jcaughtN68572 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68572, [Exception])) {
                $e = $jcaughtN68572
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORYERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.GET_INSTANCE, $e)
            }
            return $null
            } else {
                throw $jcaughtN68572
            }
        }
        return $null
    }
}


