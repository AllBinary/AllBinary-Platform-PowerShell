# Generated Code Do Not Modify
# package org.allbinary.business.context.configuration

class ContextConfigurationTableMapping : JObject {
    static [string] $jinterfaces = ' TableMappingInterface '
    [object] $contextConfigurationInterface = $null

    [void] initFields_ContextConfigurationTableMapping() {
    }
    [object] jinit_ContextConfigurationTableMapping_1($contextConfigurationInterface_l) {
        $this.jinit_JObject_0()
        $this.initFields_ContextConfigurationTableMapping()
        $this.contextConfigurationInterface = $contextConfigurationInterface_l
        return $this
    }
    [object] toHashMap_0() {
        $hashMap = [StdUtil]::getInstance_0().createHashMap_0()
        return $hashMap
        return $null
    }
    [object] getKey_0() {
        return [ContextConfigurationData]::getInstance_0().NAME
        return $null
    }
    [object] toVector_0() {
        $vector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        return $vector
        return $null
    }
}


