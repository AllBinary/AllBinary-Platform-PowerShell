# Generated Code Do Not Modify
# package org.allbinary.image.opengles

class OpenGLImageCacheFactory : JObject {
    static [object] $IMAGE_CACHE = $null

    static OpenGLImageCacheFactory() {
        [OpenGLImageCacheFactory]::IMAGE_CACHE = [OpenGLImageCache]::new().jinit_OpenGLImageCache_0()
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
    }
}


