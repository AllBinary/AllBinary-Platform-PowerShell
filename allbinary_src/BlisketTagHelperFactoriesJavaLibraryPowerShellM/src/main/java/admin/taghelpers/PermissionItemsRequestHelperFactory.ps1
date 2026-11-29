# Generated Code Do Not Modify
# package admin.taghelpers

class PermissionItemsRequestHelperFactory : TagHelperFactory {
    [object] $logUtil = $null

    [void] initFields_PermissionItemsRequestHelperFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_PermissionItemsRequestHelperFactory_0() {
        $this.jinit_TagHelperFactory_0()
        $this.initFields_PermissionItemsRequestHelperFactory()
        return $this
    }
    [object] getInstance_2($hashMap, $pageContext) {
        try {
            return [PermissionItemsRequestHelper]::new().jinit_PermissionItemsRequestHelper_2($hashMap, $pageContext)
        } catch {
            $jcaughtN68766 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68766, [Exception])) {
                $e = $jcaughtN68766
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORYERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.GET_INSTANCE, $e)
            }
            return $null
            } else {
                throw $jcaughtN68766
            }
        }
        return $null
    }
}


