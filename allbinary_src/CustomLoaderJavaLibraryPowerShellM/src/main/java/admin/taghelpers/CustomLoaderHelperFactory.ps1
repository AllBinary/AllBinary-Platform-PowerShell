# Generated Code Do Not Modify
# package admin.taghelpers

class CustomLoaderHelperFactory : JObject {
    static [string] $jinterfaces = ' TagHelperFactoryInterface '
    static [object] $CLASSNAME = 'admin.taghelpers.CustomLoaderHelper'
    static [object] $FACTORYNAME = 'CustomLoaderHelperFactory'

    [void] initFields_CustomLoaderHelperFactory() {
    }
    [object] jinit_CustomLoaderHelperFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_CustomLoaderHelperFactory()
        return $this
    }
    [object] getInstance_2($hashMap, $pageContext) {
        $abeClientInformation = [ServiceClientInformationInterfaceFactory]::getInstance_0()
        return [HelperFactory]::getInstance_5($abeClientInformation, [CustomLoaderHelperFactory]::FACTORYNAME, [CustomLoaderHelperFactory]::CLASSNAME, $hashMap, $pageContext)
        return $null
    }
    [object] getInstance_1($abeClientInformation) {
        return [HelperFactory]::getInstance_3($abeClientInformation, [CustomLoaderHelperFactory]::FACTORYNAME, [CustomLoaderHelperFactory]::CLASSNAME)
        return $null
    }
}


