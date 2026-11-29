# Generated Code Do Not Modify
# package org.allbinary.image.opengles

class OpenGLESImage : Image {
    static [string] $jinterfaces = ' OpenGLSurfaceChangedInterface '
    [object] $commonStrings = $null
    [object] $textureFactory = $null
    [object] $openGLBitmap = $null
    [object] $openGLESImageProperties = $null
    [object] $imageProcessor = $null
    [object] $openGLESImageTranslate = $null
    static [object] $NULL_OPENGL_IMAGE = $null
    static [object] $texture2dList = $null
    static [object] $TYPE = 4

    static OpenGLESImage() {
        [OpenGLESImage]::NULL_OPENGL_IMAGE = [OpenGLESImage]::new().jinit_OpenGLESImage_3([NullImage]::NULL_IMAGE, [PlatformBitmapBaseFactory]::NULL_PLATFORM_BITMAP_BASE_FACTORY, [PlatformTextureBaseFactory]::NULL_PLATFORM_TEXTURE_BASE_FACTORY)
        [OpenGLESImage]::texture2dList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
    }

    [void] initFields_OpenGLESImage() {
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.openGLESImageProperties = [OpenGLESImageProperties]::new().jinit_OpenGLESImageProperties_0()
        $this.imageProcessor = [OpenGLESImageProcessor]::getInstance_0()
        $this.openGLESImageTranslate = [OpenGLESImageTranslate]::getInstance_0()
    }
    [object] jinit_OpenGLESImage_3($image, $bitmapFactory, $textureFactory_l) {
        $this.jinit_Image_0()
        $this.initFields_OpenGLESImage()
        $this.openGLBitmap = $bitmapFactory.createBitmap_1($image)
        $this.textureFactory = $textureFactory_l
        return $this
    }
    [void] set_1($gl) {
        throw [JR]::throwable([Exception]::new().jinit_Exception_1($this.commonStrings.NOT_IMPLEMENTED))
    }
    [object] initTexture_1($gl) {
        return $false
        return $null
    }
    [void] drawRegion_9($gl, $viewHeight, $x_src, $y_src, $width_l, $height_l, $x, $y, $z) {
    }
    [void] draw_4($gl, $x, $y, $z) {
    }
    [object] getType_0() {
        return [OpenGLESImage]::TYPE
        return $null
    }
}


