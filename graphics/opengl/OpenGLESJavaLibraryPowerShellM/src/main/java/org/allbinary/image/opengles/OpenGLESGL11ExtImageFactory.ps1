# Generated Code Do Not Modify
# package org.allbinary.image.opengles

class OpenGLESGL11ExtImageFactory : OpenGLImageFactory {

    [void] initFields_OpenGLESGL11ExtImageFactory() {
    }

    [object] jinit_OpenGLESGL11ExtImageFactory_0() {
        $this.jinit_OpenGLImageFactory_0()
        $this.initFields_OpenGLESGL11ExtImageFactory()
        return $this
    }
    [object] getInstance_3($image, $bitmapFactory, $textureFactory) {
        return [OpenGLESGL11ExtImage]::new().jinit_OpenGLESGL11ExtImage_3($image, $bitmapFactory, $textureFactory)
        return $null
    }
}


