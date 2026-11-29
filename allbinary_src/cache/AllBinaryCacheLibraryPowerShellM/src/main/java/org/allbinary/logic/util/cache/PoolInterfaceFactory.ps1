# Generated Code Do Not Modify
# package org.allbinary.logic.util.cache

class PoolInterfaceFactory : JObject {

    [void] initFields_PoolInterfaceFactory() {
    }
    [object] jinit_PoolInterfaceFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_PoolInterfaceFactory()
        return $this
    }
    static [object] getInstance_3($cacheableInterfaceFactoryInterface, $poolType, $cachePolicy) {
        throw [JR]::throwable([Exception]::new().jinit_Exception_1(('No Such PoolType: ' + $poolType.toString_0())))
        return $null
    }
}


