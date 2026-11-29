# Generated Code Do Not Modify
# package org.allbinary.media.image

class ImageJ2SEUtil : JObject {
    [object] $TRANSPARENT_COLOR = $null
    static [object] $instance = $null

    static ImageJ2SEUtil() {
        [ImageJ2SEUtil]::instance = [ImageJ2SEUtil]::new().jinit_ImageJ2SEUtil_0()
    }

    [void] initFields_ImageJ2SEUtil() {
        $this.TRANSPARENT_COLOR = [Color]::new().jinit_Color_4(0, 0, 0, 0)
    }

    [object] jinit_ImageJ2SEUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_ImageJ2SEUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [ImageJ2SEUtil]::instance
        return $null
    }
}


