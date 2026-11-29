# Generated Code Do Not Modify
# package admin.taghelpers

class DownloadItemsRequestHelperFactory : TagHelperFactory {
    [object] $logUtil = $null

    [void] initFields_DownloadItemsRequestHelperFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_DownloadItemsRequestHelperFactory_0() {
        $this.jinit_TagHelperFactory_0()
        $this.initFields_DownloadItemsRequestHelperFactory()
        return $this
    }
    [object] getInstance_2($hashMap, $pageContext) {
        try {
            return [DownloadItemsRequestHelper]::new().jinit_DownloadItemsRequestHelper_2($hashMap, $pageContext)
        } catch {
            $jcaughtN68682 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68682, [Exception])) {
                $e = $jcaughtN68682
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORYERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.GET_INSTANCE, $e)
            }
            return $null
            } else {
                throw $jcaughtN68682
            }
        }
        return $null
    }
}


