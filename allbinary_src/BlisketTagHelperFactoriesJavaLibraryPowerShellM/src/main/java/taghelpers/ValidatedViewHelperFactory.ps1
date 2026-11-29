# Generated Code Do Not Modify
# package taghelpers

class ValidatedViewHelperFactory : TagHelperFactory {
    [object] $logUtil = $null

    [void] initFields_ValidatedViewHelperFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_ValidatedViewHelperFactory_0() {
        $this.jinit_TagHelperFactory_0()
        $this.initFields_ValidatedViewHelperFactory()
        return $this
    }
    [object] getInstance_2($hashMap, $pageContext) {
        try {
            return [ValidationViewHelper]::new().jinit_ValidationViewHelper_2($hashMap, $pageContext)
        } catch {
            $jcaughtN69082 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69082, [Exception])) {
                $e = $jcaughtN69082
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORYERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.GET_INSTANCE, $e)
            }
            return $null
            } else {
                throw $jcaughtN69082
            }
        }
        return $null
    }
}


