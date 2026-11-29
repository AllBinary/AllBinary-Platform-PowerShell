# Generated Code Do Not Modify
# package admin.taghelpers

class DownloadItemsHelperFactory : JObject {
    static [string] $jinterfaces = ' TagHelperFactoryInterface '
    static [object] $CLASSNAME = 'admin.taghelpers.DownloadItemsHelper'
    static [object] $FACTORYNAME = 'DownloadItemsHelperFactory'

    [void] initFields_DownloadItemsHelperFactory() {
    }
    [object] jinit_DownloadItemsHelperFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_DownloadItemsHelperFactory()
        return $this
    }
    [object] getInstance_2($hashMap, $pageContext) {
        return [HelperFactory]::getInstance_4([DownloadItemsHelperFactory]::FACTORYNAME, [DownloadItemsHelperFactory]::CLASSNAME, $hashMap, $pageContext)
        return $null
    }
}


