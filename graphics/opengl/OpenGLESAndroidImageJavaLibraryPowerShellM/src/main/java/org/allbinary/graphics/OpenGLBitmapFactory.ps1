# Generated Code Do Not Modify
# package org.allbinary.graphics

class OpenGLBitmapFactory : PlatformBitmapBaseFactory {
    [object] $ARGB_8888 = $null
    static [object] $instance = $null

    static OpenGLBitmapFactory() {
        [OpenGLBitmapFactory]::instance = [OpenGLBitmapFactory]::new().jinit_OpenGLBitmapFactory_0()
    }

    [void] initFields_OpenGLBitmapFactory() {
        $this.ARGB_8888 = [OpenGLBitmapConfig]::new().jinit_OpenGLBitmapConfig_1([Bitmap]::Config.ARGB_8888)
    }

    [object] jinit_OpenGLBitmapFactory_0() {
        $this.jinit_PlatformBitmapBaseFactory_0()
        $this.initFields_OpenGLBitmapFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [OpenGLBitmapFactory]::instance
        return $null
    }
    [object] createBitmap_3($width, $height, $config) {
        return [OpenGLBitmap]::new().jinit_OpenGLBitmap_1([Bitmap]::createBitmap_3($width, $height, $config.bitmapConfig))
        return $null
    }
    [object] decodeStream_1($inputStream) {
        return [OpenGLBitmap]::new().jinit_OpenGLBitmap_1([BitmapFactory]::decodeStream_1($inputStream))
        return $null
    }
    [object] createBitmap_1($image) {
        return [OpenGLBitmap]::new().jinit_OpenGLBitmap_1(($image).getBitmap_0())
        return $null
    }
}


