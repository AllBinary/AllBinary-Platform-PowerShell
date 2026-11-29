# Generated Code Do Not Modify
# package org.allbinary.media.image.cache

class BufferedImageCacheable : JObject {
    static [string] $jinterfaces = ' CacheableInterface '
    [object] $key = $null
    [object] $bufferedImage = $null

    [void] initFields_BufferedImageCacheable() {
    }
    [object] jinit_BufferedImageCacheable_1($key_l) {
        $this.jinit_JObject_0()
        $this.initFields_BufferedImageCacheable()
        $this.key = $key_l
        $this.setBufferedImage_1([BufferedImage]::new().jinit_BufferedImage_3($key_l.getWidth_0(), $key_l.getHeight_0(), $key_l.getType_0()))
        return $this
    }
    [object] getKey_0() {
        return $this.key
        return $null
    }
    [object] getBufferedImage_0() {
        return $this.bufferedImage
        return $null
    }
    [void] setBufferedImage_1($bufferedImage_l) {
        $this.bufferedImage = $bufferedImage_l
    }
    [object] toString_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1([JR]::getClass($this).getName_0())
        $stringBuffer.append_1(' ')
        $stringBuffer.append_1($this.getKey_0().toString_0())
        return $stringBuffer.toString_0()
        return $null
    }
}


