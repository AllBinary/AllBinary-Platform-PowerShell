# Generated Code Do Not Modify
# package org.allbinary.graphics.color

class ColorCacheable : JObject {
    static [string] $jinterfaces = ' CacheableInterface '
    [object] $key = $null
    [object] $color = $null

    [void] initFields_ColorCacheable() {
    }
    [object] jinit_ColorCacheable_1($key_l) {
        $this.jinit_JObject_0()
        $this.initFields_ColorCacheable()
        $this.key = $key_l
        $this.color = [Color]::new().jinit_Color_1(($key_l).intValue_0())
        return $this
    }
    [object] getKey_0() {
        return $this.key
        return $null
    }
    [object] getColor_0() {
        return $this.color
        return $null
    }
    [void] setColor_1($color_l) {
        $this.color = $color_l
    }
}


