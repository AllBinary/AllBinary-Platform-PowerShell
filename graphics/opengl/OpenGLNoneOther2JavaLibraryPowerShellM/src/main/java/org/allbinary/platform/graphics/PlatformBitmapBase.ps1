# Generated Code Do Not Modify
# package org.allbinary.platform.graphics

class PlatformBitmapBase : JObject {
    [object] $alpha = 0
    [object] $basicColor = $null
    static [object] $NULL_PLATFORM_BITMAP_BASE = $null

    static PlatformBitmapBase() {
        [PlatformBitmapBase]::NULL_PLATFORM_BITMAP_BASE = [PlatformBitmapBase]::new().jinit_PlatformBitmapBase_0()
    }

    [void] initFields_PlatformBitmapBase() {
        $this.alpha = 255
        $this.basicColor = [BasicColorFactory]::getInstance_0().NULL_COLOR
    }

    [object] jinit_PlatformBitmapBase_0() {
        $this.jinit_JObject_0()
        $this.initFields_PlatformBitmapBase()
        return $this
    }
    [object] getWidth_0() {
        return 0
        return $null
    }
    [object] getHeight_0() {
        return 0
        return $null
    }
    [object] getImage_0() {
        return [NullImage]::NULL_IMAGE
        return $null
    }
}


