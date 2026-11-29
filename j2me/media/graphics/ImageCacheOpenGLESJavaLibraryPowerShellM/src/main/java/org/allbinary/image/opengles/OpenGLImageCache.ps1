# Generated Code Do Not Modify
# package org.allbinary.image.opengles

class OpenGLImageCache : ImageCache {
    [object] $imageCache = $null
    [object] $preResourceImageUtil = $null
    [object] $gl = $null
    [object] $lock = $null
    [object] $list = $null
    [object] $renderer = $null

    [void] initFields_OpenGLImageCache() {
        $this.imageCache = [ImageCacheFactory]::getInstance_0()
        $this.preResourceImageUtil = [PreResourceImageUtil]::getInstance_0()
        $this.gl = [NullGL10]::NULL_GL10
        $this.lock = [SynchObject]::new().jinit_SynchObject_0()
        $this.list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.renderer = [AllBinaryRendererBase3]::new().jinit_AllBinaryRendererBase3_0()
    }
    [object] jinit_OpenGLImageCache_0() {
        $this.jinit_ImageCache_0()
        $this.initFields_OpenGLImageCache()
        return $this
    }
    [void] addListener_1($renderer_l) {
        $this.renderer = $renderer_l
    }
    [void] update_1($gl_l) {
        $this.gl = $gl_l
        if ($true) {
            $index = [JR]::i32($this.list.size_0() - 1)
            for (; ($index -ge 0); $index--) {
                $openGLESImage = ($this.list.objectArray[$index])
                if ((-not [JR]::eq($openGLESImage, [OpenGLESImage]::NULL_OPENGL_IMAGE))) {
                    $openGLESImage.set_1($gl_l)
                }
            }
        }
    }
    [object] createImage_3($caller, $width, $height) {
        $textureSize = $width
        if (($height -gt $width)) {
            $textureSize = $height
        }
        while (((($textureSize % 4)) -ne 0)) {
            $textureSize++
        }
        $width = $textureSize
        $height = $textureSize
        $image2 = $this.imageCache.get_3($caller, $width, $height)
        $image = $this.preResourceImageUtil.encapsulate_1($image2)
        if ($true) {
            if ((-not [JR]::eq($image, [NullImage]::NULL_IMAGE))) {
                $this.list.add_1($image)
            }
        }
        return $image
        return $null
    }
    [object] createImageFromInputStream_2($key, $inputStream) {
        $cachedImage = $this.imageCache.getWithKey_1($key)
        $image = $this.preResourceImageUtil.encapsulate_1($cachedImage)
        if ($true) {
            if ((-not [JR]::eq($image, [NullImage]::NULL_IMAGE))) {
                $this.list.add_1($image)
            }
        }
        return $image
        return $null
    }
    [object] getGlP_0() {
        return $this.gl
        return $null
    }
    [void] init_1($image) {
        try {
            if ($true) {
                if ($this.list.contains_1($image)) {
                    throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
                }
                $this.list.add_1($image)
            }
            $this.renderer.add_1($image)
        } catch {
            $jcaughtN78740 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN78740, [Exception])) {
                $e = $jcaughtN78740
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.INIT, $e)
            } else {
                throw $jcaughtN78740
            }
        }
    }
}


