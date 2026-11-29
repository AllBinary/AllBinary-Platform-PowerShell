# Generated Code Do Not Modify
# package admin.taghelpers

class CategoryRequestHelperFactory : TagHelperFactory {
    [object] $logUtil = $null

    [void] initFields_CategoryRequestHelperFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_CategoryRequestHelperFactory_0() {
        $this.jinit_TagHelperFactory_0()
        $this.initFields_CategoryRequestHelperFactory()
        return $this
    }
    [object] getInstance_2($hashMap, $pageContext) {
        try {
            return [CategoryRequestHelper]::new().jinit_CategoryRequestHelper_2($hashMap, $pageContext)
        } catch {
            $jcaughtN68932 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68932, [Exception])) {
                $e = $jcaughtN68932
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORYERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.GET_INSTANCE, $e)
            }
            return $null
            } else {
                throw $jcaughtN68932
            }
        }
        return $null
    }
}


