# Generated Code Do Not Modify
# package admin.taghelpers

class OrderHelperFactory : TagHelperFactory {
    [object] $logUtil = $null

    [void] initFields_OrderHelperFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_OrderHelperFactory_0() {
        $this.jinit_TagHelperFactory_0()
        $this.initFields_OrderHelperFactory()
        return $this
    }
    [object] getInstance_2($hashMap, $pageContext) {
        try {
            return [OrderHelper]::new().jinit_OrderHelper_2($hashMap, $pageContext)
        } catch {
            $jcaughtN69246 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69246, [Exception])) {
                $e = $jcaughtN69246
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORYERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.GET_INSTANCE, $e)
            }
            return $null
            } else {
                throw $jcaughtN69246
            }
        }
        return $null
    }
}


