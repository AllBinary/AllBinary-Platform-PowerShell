# Generated Code Do Not Modify
# package javax.microedition.lcdui

class PlatformImage : JObject {

    [void] initFields_PlatformImage() {
    }

    [object] jinit_PlatformImage_0() {
        $this.jinit_JObject_0()
        $this.initFields_PlatformImage()
        return $this
    }
    [object] getImage_1($graphicsSurface2) {
        return [NullImage]::NULL_IMAGE
        return $null
    }
    [object] getSurfaceWidth_2($graphicsSurface2, $width) {
        return $width
        return $null
    }
    [object] getSurfaceHeight_2($graphicsSurface2, $height) {
        return $height
        return $null
    }
    [object] getWidth_2($image, $width) {
        return $width
        return $null
    }
    [object] getHeight_2($image, $height) {
        return $height
        return $null
    }
    [object] getGraphics_4($graphicsSurface, $width, $height, $image) {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    [void] drawImage_6($image, $x, $y, $anchor, $g2, $g) {
    }
    [void] drawRegion_10($image, $x_src, $y_src, $width, $height, $transform, $x_dst, $y_dst, $anchor, $g) {
    }
    [void] getRGB_8($argb, $offset, $scanlength, $x, $y, $width, $height, $image) {
    }
    [void] setRGB_8($argb, $offset, $scanlength, $x, $y, $width, $height, $image) {
    }
    [object] getData_1($image) {
        return [NullUtil]::getInstance_0().NULL_INT_ARRAY
        return $null
    }
}


