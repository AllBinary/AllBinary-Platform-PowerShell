# Generated Code Do Not Modify
# package org.allbinary.image.opengles

class OpenGLESGL10ImageFactory : OpenGLImageFactory {

    [void] initFields_OpenGLESGL10ImageFactory() {
    }

    [object] jinit_OpenGLESGL10ImageFactory_0() {
        $this.jinit_OpenGLImageFactory_0()
        $this.initFields_OpenGLESGL10ImageFactory()
        return $this
    }
    [object] getInstance_3($image, $bitmapFactory, $textureFactory) {
        return [OpenGLESGL10Image]::new().jinit_OpenGLESGL10Image_3($image, $bitmapFactory, $textureFactory)
        return $null
    }
}


