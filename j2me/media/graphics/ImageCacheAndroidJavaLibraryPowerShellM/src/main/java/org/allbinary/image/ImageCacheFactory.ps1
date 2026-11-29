# Generated Code Do Not Modify
# package org.allbinary.image

class ImageCacheFactory : JObject {
    static [object] $IMAGE_CACHE = $null

    static ImageCacheFactory() {
        [ImageCacheFactory]::IMAGE_CACHE = [ImageCache]::new().jinit_ImageCache_0()
    }

    [void] initFields_ImageCacheFactory() {
    }

    [object] jinit_ImageCacheFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_ImageCacheFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [ImageCacheFactory]::IMAGE_CACHE
        return $null
    }
    static [void] init_0() {
    }
}


