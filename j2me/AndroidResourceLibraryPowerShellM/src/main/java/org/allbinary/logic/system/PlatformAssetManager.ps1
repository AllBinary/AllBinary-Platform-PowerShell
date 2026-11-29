# Generated Code Do Not Modify
# package org.allbinary.logic.system

class PlatformAssetManager : JObject {
    static [object] $instance = $null

    static PlatformAssetManager() {
        [PlatformAssetManager]::instance = [PlatformAssetManager]::new().jinit_PlatformAssetManager_0()
    }

    [void] initFields_PlatformAssetManager() {
    }

    [object] jinit_PlatformAssetManager_0() {
        $this.jinit_JObject_0()
        $this.initFields_PlatformAssetManager()
        return $this
    }
    static [object] getInstance_0() {
        return [PlatformAssetManager]::instance
        return $null
    }
    [object] getResourceAsStream_1($resource) {
        $resourceUtil = [ResourceUtil]::getInstance_0()
        $inputStream = $resourceUtil.getResourceAsStream_1($resource)
        return $inputStream
        return $null
    }
}


