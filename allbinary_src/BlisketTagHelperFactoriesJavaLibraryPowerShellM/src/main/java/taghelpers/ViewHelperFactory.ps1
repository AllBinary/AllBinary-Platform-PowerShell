# Generated Code Do Not Modify
# package taghelpers

class ViewHelperFactory : TagHelperFactory {
    [object] $logUtil = $null

    [void] initFields_ViewHelperFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_ViewHelperFactory_0() {
        $this.jinit_TagHelperFactory_0()
        $this.initFields_ViewHelperFactory()
        return $this
    }
    [object] getInstance_2($hashMap, $pageContext) {
        try {
            return [ViewHelper]::new().jinit_ViewHelper_2($hashMap, $pageContext)
        } catch {
            $jcaughtN68952 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68952, [Exception])) {
                $e = $jcaughtN68952
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORYERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.GET_INSTANCE, $e)
            }
            return $null
            } else {
                throw $jcaughtN68952
            }
        }
        return $null
    }
}


