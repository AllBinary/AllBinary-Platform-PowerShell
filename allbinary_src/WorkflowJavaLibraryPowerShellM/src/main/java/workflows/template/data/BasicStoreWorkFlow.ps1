# Generated Code Do Not Modify
# package workflows.template.data

class BasicStoreWorkFlow : BasicWorkFlow {
    static [string] $jinterfaces = ' StoreWorkFlowInterface '

    [void] initFields_BasicStoreWorkFlow() {
    }
    [object] jinit_BasicStoreWorkFlow_2($propertiesHashMap_l, $pageContext_l) {
        $this.jinit_BasicWorkFlow_2($propertiesHashMap_l, $pageContext_l)
        $this.initFields_BasicStoreWorkFlow()
        return $this
    }
    [object] getStoreName_0() {
        return $this.getPropertiesHashMap_0().get_1([StoreFrontData]::getInstance_0().NAME)
        return $null
    }
}


