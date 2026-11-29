# Generated Code Do Not Modify
# package taghelpers.transform.info

class TransformInfoRequestHelperFactory : TagHelperFactory {
    [object] $logUtil = $null

    [void] initFields_TransformInfoRequestHelperFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_TransformInfoRequestHelperFactory_0() {
        $this.jinit_TagHelperFactory_0()
        $this.initFields_TransformInfoRequestHelperFactory()
        return $this
    }
    [object] getInstance_2($hashMap, $pageContext) {
        try {
            return [TransformInfoRequestHelper]::new().jinit_TransformInfoRequestHelper_2($hashMap, $pageContext)
        } catch {
            $jcaughtN68754 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68754, [Exception])) {
                $e = $jcaughtN68754
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORYERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.GET_INSTANCE, $e)
            }
            return $null
            } else {
                throw $jcaughtN68754
            }
        }
        return $null
    }
}


