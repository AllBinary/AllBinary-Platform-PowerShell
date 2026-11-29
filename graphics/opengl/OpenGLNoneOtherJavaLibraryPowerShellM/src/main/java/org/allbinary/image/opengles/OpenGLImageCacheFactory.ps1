# Generated Code Do Not Modify
# package org.allbinary.image.opengles

class OpenGLImageCacheFactory : JObject {
    static [object] $IMAGE_CACHE = $null

    static OpenGLImageCacheFactory() {
        [OpenGLImageCacheFactory]::IMAGE_CACHE = [ImageCache]::NULL_IMAGE_CACHE
    }

    [void] initFields_OpenGLImageCacheFactory() {
    }

    [object] jinit_OpenGLImageCacheFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_OpenGLImageCacheFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [OpenGLImageCacheFactory]::IMAGE_CACHE
        return $null
    }
    static [void] init_0() {
        if (([JR]::isNull([OpenGLImageCacheFactory]::IMAGE_CACHE))) {
        }
    }
}


