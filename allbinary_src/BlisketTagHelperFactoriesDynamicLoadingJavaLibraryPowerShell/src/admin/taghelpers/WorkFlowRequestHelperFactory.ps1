# Generated Code Do Not Modify
# package admin.taghelpers

class WorkFlowRequestHelperFactory : JObject {
    static [string] $jinterfaces = ' TagHelperFactoryInterface '
    static [object] $CLASSNAME = 'admin.taghelpers.WorkFlowHelper'
    static [object] $FACTORYNAME = 'WorkFlowHelperFactory'

    [void] initFields_WorkFlowRequestHelperFactory() {
    }
    [object] jinit_WorkFlowRequestHelperFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_WorkFlowRequestHelperFactory()
        return $this
    }
    [object] getInstance_2($hashMap, $pageContext) {
        return [HelperFactory]::getInstance_4([WorkFlowRequestHelperFactory]::FACTORYNAME, [WorkFlowRequestHelperFactory]::CLASSNAME, $hashMap, $pageContext)
        return $null
    }
}


