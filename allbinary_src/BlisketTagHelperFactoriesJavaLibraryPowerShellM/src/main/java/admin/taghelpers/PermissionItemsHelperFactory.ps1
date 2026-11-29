# Generated Code Do Not Modify
# package admin.taghelpers

class PermissionItemsHelperFactory : TagHelperFactory {
    [object] $logUtil = $null

    [void] initFields_PermissionItemsHelperFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_PermissionItemsHelperFactory_0() {
        $this.jinit_TagHelperFactory_0()
        $this.initFields_PermissionItemsHelperFactory()
        return $this
    }
    [object] getInstance_2($hashMap, $pageContext) {
        try {
            return [PermissionItemsHelper]::new().jinit_PermissionItemsHelper_2($hashMap, $pageContext)
        } catch {
            $jcaughtN68547 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68547, [Exception])) {
                $e = $jcaughtN68547
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORYERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.GET_INSTANCE, $e)
            }
            return $null
            } else {
                throw $jcaughtN68547
            }
        }
        return $null
    }
}


