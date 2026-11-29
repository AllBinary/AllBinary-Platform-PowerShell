# Generated Code Do Not Modify
# package org.allbinary.logic.util.cache

class NoCacheableFactory : JObject {
    static [string] $jinterfaces = ' CacheableInterfaceFactoryInterface '

    [void] initFields_NoCacheableFactory() {
    }
    [object] jinit_NoCacheableFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_NoCacheableFactory()
        return $this
    }
    [object] getInstance_1($key) {
        throw [JR]::throwable([Exception]::new().jinit_Exception_1('This Factory Does Not'))
        return $null
    }
}


