# Generated Code Do Not Modify
# package admin.taghelpers

class WorkFlowHelperFactory : JObject {
    static [string] $jinterfaces = ' TagHelperFactoryInterface '
    static [object] $CLASSNAME = 'admin.taghelpers.WorkFlowHelper'
    static [object] $FACTORYNAME = 'WorkFlowHelperFactory'

    [void] initFields_WorkFlowHelperFactory() {
    }
    [object] jinit_WorkFlowHelperFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_WorkFlowHelperFactory()
        return $this
    }
    [object] getInstance_2($hashMap, $pageContext) {
        return [HelperFactory]::getInstance_4([WorkFlowHelperFactory]::FACTORYNAME, [WorkFlowHelperFactory]::CLASSNAME, $hashMap, $pageContext)
        return $null
    }
}


