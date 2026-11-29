# Generated Code Do Not Modify
# package org.allbinary.platform.opengles

class PlatformTextureBaseFactory : JObject {
    [object] $commonStrings = $null
    static [object] $NULL_PLATFORM_TEXTURE_BASE_FACTORY = $null

    static PlatformTextureBaseFactory() {
        [PlatformTextureBaseFactory]::NULL_PLATFORM_TEXTURE_BASE_FACTORY = [PlatformTextureBaseFactory]::new().jinit_PlatformTextureBaseFactory_0()
    }

    [void] initFields_PlatformTextureBaseFactory() {
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }

    [object] jinit_PlatformTextureBaseFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_PlatformTextureBaseFactory()
        return $this
    }
    [void] load_6($gl, $target, $level, $image, $border, $flip) {
    }
}


