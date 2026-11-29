# Generated Code Do Not Modify
# package org.allbinary.graphics

class OpenGLBitmap : PlatformBitmapBase {
    [object] $bitmap = $null

    [void] initFields_OpenGLBitmap() {
    }
    [object] jinit_OpenGLBitmap_1($bitmap_l) {
        $this.jinit_PlatformBitmapBase_0()
        $this.initFields_OpenGLBitmap()
        $this.bitmap = $bitmap_l
        return $this
    }
    [void] getPixels_7($pixels, $offset, $stride, $x, $y, $width, $height) {
        $this.bitmap.getPixels_7($pixels, $offset, $stride, $x, $y, $width, $height)
    }
    [void] setPixels_7($pixels, $offset, $stride, $x, $y, $width, $height) {
        $this.bitmap.setPixels_7($pixels, $offset, $stride, $x, $y, $width, $height)
    }
    [object] getWidth_0() {
        return $this.bitmap.getWidth_0()
        return $null
    }
    [object] getHeight_0() {
        return $this.bitmap.getHeight_0()
        return $null
    }
    [void] recycle_0() {
        $this.bitmap.recycle_0()
    }
}


