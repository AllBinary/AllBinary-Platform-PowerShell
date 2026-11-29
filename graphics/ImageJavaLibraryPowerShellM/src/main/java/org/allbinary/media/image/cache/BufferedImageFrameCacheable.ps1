# Generated Code Do Not Modify
# package org.allbinary.media.image.cache

class BufferedImageFrameCacheable : JObject {
    static [string] $jinterfaces = ' CacheableInterface '
    [object] $frame = $null
    [object] $bufferedImage = $null

    [void] initFields_BufferedImageFrameCacheable() {
    }
    [object] jinit_BufferedImageFrameCacheable_2($bufferedImage_l, $frame_l) {
        $this.jinit_JObject_0()
        $this.initFields_BufferedImageFrameCacheable()
        $this.frame = $frame_l
        $this.setBufferedImage_1($bufferedImage_l)
        return $this
    }
    [object] getKey_0() {
        return $this.frame
        return $null
    }
    [object] getBufferedImage_0() {
        return $this.bufferedImage
        return $null
    }
    [void] setBufferedImage_1($bufferedImage_l) {
        $this.bufferedImage = $bufferedImage_l
    }
    [object] getFrame_0() {
        return $this.frame
        return $null
    }
    [void] setFrame_1($frame_l) {
        $this.frame = $frame_l
    }
    [object] toString_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1([JR]::getClass($this).getName_0())
        $stringBuffer.append_1(' Frame: ')
        $stringBuffer.appendlong_1($this.getFrame_0())
        return $stringBuffer.toString_0()
        return $null
    }
}


