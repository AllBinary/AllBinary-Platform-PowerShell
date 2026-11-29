# Generated Code Do Not Modify
# package org.allbinary.logic.system.loader

class WebappClassLoaderInfo : JObject {
    static [object] $classLoader = $null

    static WebappClassLoaderInfo() {
        [WebappClassLoaderInfo]::classLoader = [NullUtil]::getInstance_0().NULL_OBJECT
    }

    [void] initFields_WebappClassLoaderInfo() {
    }
    [object] jinit_WebappClassLoaderInfo_0() {
        $this.jinit_JObject_0()
        $this.initFields_WebappClassLoaderInfo()
        return $this
    }
    static [void] setLoader_1($classLoader_l) {
        [WebappClassLoaderInfo]::classLoader = $classLoader_l
    }
    static [object] getLoader_0() {
        return [WebappClassLoaderInfo]::classLoader
        return $null
    }
}


