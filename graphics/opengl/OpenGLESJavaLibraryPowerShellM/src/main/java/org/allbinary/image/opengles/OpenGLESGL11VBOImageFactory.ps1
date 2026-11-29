# Generated Code Do Not Modify
# package org.allbinary.image.opengles

class OpenGLESGL11VBOImageFactory : OpenGLImageFactory {

    [void] initFields_OpenGLESGL11VBOImageFactory() {
    }

    [object] jinit_OpenGLESGL11VBOImageFactory_0() {
        $this.jinit_OpenGLImageFactory_0()
        $this.initFields_OpenGLESGL11VBOImageFactory()
        return $this
    }
    [object] getInstance_3($image, $bitmapFactory, $textureFactory) {
        return [OpenGLESGL10Image]::new().jinit_OpenGLESGL10Image_3($image, $bitmapFactory, $textureFactory)
        return $null
    }
}


