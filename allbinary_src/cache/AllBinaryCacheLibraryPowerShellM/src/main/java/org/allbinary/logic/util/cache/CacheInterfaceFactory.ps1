# Generated Code Do Not Modify
# package org.allbinary.logic.util.cache

class CacheInterfaceFactory : JObject {

    [void] initFields_CacheInterfaceFactory() {
    }
    [object] jinit_CacheInterfaceFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_CacheInterfaceFactory()
        return $this
    }
    static [object] getInstance_2($cacheType, $cachePolicy) {
        throw [JR]::throwable([Exception]::new().jinit_Exception_1(('No such ' + $cacheType.toString_0())))
        return $null
    }
}


