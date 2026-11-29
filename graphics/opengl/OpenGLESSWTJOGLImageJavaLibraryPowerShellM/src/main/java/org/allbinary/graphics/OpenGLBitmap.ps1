# Generated Code Do Not Modify
# package org.allbinary.graphics

class OpenGLBitmap : PlatformBitmapBase {
    [object] $image = $null

    [void] initFields_OpenGLBitmap() {
    }
    [object] jinit_OpenGLBitmap_1($bitmap) {
        $this.jinit_PlatformBitmapBase_0()
        $this.initFields_OpenGLBitmap()
        $this.image = $bitmap
        return $this
    }
    [object] getImage_0() {
        return $this.image
        return $null
    }
    [object] getDepth_0() {
        if ($this.image.isMutable_0()) {
            $mutableImage = $this.image
            return $mutableImage.getDepth_0()
        } else {
            $immutableImage = $this.image
            return $immutableImage.getDepth_0()
        }
        return $null
    }
    [void] getPixels_7($pixels, $offset, $stride, $x, $y, $width, $height) {
        if ($this.image.isMutable_0()) {
            $mutableImage = $this.image
            $mutableImage.getRGB_7($pixels, $offset, $stride, $x, $y, $width, $height)
        } else {
            $immutableImage = $this.image
            $immutableImage.getRGB_7($pixels, $offset, $stride, $x, $y, $width, $height)
        }
    }
    [void] setPixels_7($pixels, $offset, $stride, $x, $y, $width, $height) {
        $this.image.setRGB2_7($pixels, $offset, $height, $x, $y, $width, $height)
    }
    [object] getWidth_0() {
        return $this.image.getWidth_0()
        return $null
    }
    [object] getHeight_0() {
        return $this.image.getHeight_0()
        return $null
    }
    [void] recycle_0() {
        [DisposalUtil]::getInstance_0().disposeImage_1($this.image)
    }
}


