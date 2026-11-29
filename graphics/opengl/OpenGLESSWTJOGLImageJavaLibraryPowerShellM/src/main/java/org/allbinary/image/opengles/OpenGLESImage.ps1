# Generated Code Do Not Modify
# package org.allbinary.image.opengles

class OpenGLESImage : Image {
    static [string] $jinterfaces = ' OpenGLSurfaceChangedInterface '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $textureFactory = $null
    [object] $openGLBitmap = $null
    [object] $imageProcessor = $null
    [object] $openGLESImageTranslate = $null
    [object] $openGLESImageProperties = $null
    static [object] $NULL_OPENGL_IMAGE = $null
    static [object] $texture2dList = $null
    static [object] $TYPE = 4

    static OpenGLESImage() {
        [OpenGLESImage]::NULL_OPENGL_IMAGE = [OpenGLESImage]::new().jinit_OpenGLESImage_3([NullImage]::NULL_IMAGE, [PlatformBitmapBaseFactory]::NULL_PLATFORM_BITMAP_BASE_FACTORY, [PlatformTextureBaseFactory]::NULL_PLATFORM_TEXTURE_BASE_FACTORY)
        [OpenGLESImage]::texture2dList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
    }

    [void] initFields_OpenGLESImage() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.imageProcessor = [OpenGLESImageProcessor]::getInstance_0()
        $this.openGLESImageTranslate = [OpenGLESImageTranslate]::getInstance_0()
        $this.openGLESImageProperties = [OpenGLESImageProperties]::new().jinit_OpenGLESImageProperties_0()
    }
    [object] jinit_OpenGLESImage_3($image, $bitmapFactory, $textureFactory_l) {
        $this.jinit_Image_2($image.getName_0(), [PostLoadImageProcessor]::NULL_POST_LOAD_IMAGE_PROCESSOR)
        $this.initFields_OpenGLESImage()
        $this.openGLBitmap = $bitmapFactory.createBitmap_1($image)
        $this.textureFactory = $textureFactory_l
        [OpenGLImageCacheFactory]::getInstance_0().init_1($this)
        $this.platformImage = [OpenGLESPostLoadPlatformImage]::getInstance_0()
        return $this
    }
    [object] getHeight_0() {
        return [JR]::d2i((($this.openGLBitmap.getHeight_0() * $this.openGLESImageProperties.scaleY2)))
        return $null
    }
    [object] getWidth_0() {
        return [JR]::d2i((($this.openGLBitmap.getWidth_0() * $this.openGLESImageProperties.scaleX2)))
        return $null
    }
    [void] set_1($gl) {
        throw [JR]::throwable([Exception]::new().jinit_Exception_1($this.commonStrings.NOT_IMPLEMENTED))
    }
    [object] initTexture_1($gl) {
        if ((-not [OpenGLESImage]::texture2dList.contains_1($this))) {
            [OpenGLESImage]::texture2dList.add_1($this)
            $textures = [int[]]::new(1)
            $gl.glEnable_1([GL10]::GL_TEXTURE_2D)
            if (($this.openGLESImageProperties.textureID -ne [JR]::i32(-1))) {
                $textures[0] = $this.openGLESImageProperties.textureID
                $gl.glDeleteTextures_3(1, $textures, 0)
            }
            $gl.glGenTextures_3(1, $textures, 0)
            $this.openGLESImageProperties.textureID = $textures[0]
            $gl.glBindTexture_2([GL10]::GL_TEXTURE_2D, $this.openGLESImageProperties.textureID)
            $gl.glTexParameterf_3([GL10]::GL_TEXTURE_2D, [GL10]::GL_TEXTURE_MIN_FILTER, [GL10]::GL_NEAREST)
            $gl.glTexParameterf_3([GL10]::GL_TEXTURE_2D, [GL10]::GL_TEXTURE_WRAP_S, [GL10]::GL_CLAMP_TO_EDGE)
            $gl.glTexParameterf_3([GL10]::GL_TEXTURE_2D, [GL10]::GL_TEXTURE_WRAP_T, [GL10]::GL_CLAMP_TO_EDGE)
            return $true
        }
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
    [object] toString_0() {
        $graphicsStrings = [GraphicsStrings]::getInstance_0()
        return [StringMaker]::new().jinit_StringMaker_0().append_1($this.getName_0()).append_1(([Image]$this).toString_0()).append_1($graphicsStrings.OPACITY).appendfloat_1($this.openGLESImageProperties.alphaf).toString_0()
        return $null
    }
}


