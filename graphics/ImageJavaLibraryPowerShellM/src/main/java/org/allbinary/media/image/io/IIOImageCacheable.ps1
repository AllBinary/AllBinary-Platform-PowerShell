# Generated Code Do Not Modify
# package org.allbinary.media.image.io

class IIOImageCacheable : JObject {
    static [string] $jinterfaces = ' CacheableInterface '
    [object] $key = $null
    [object] $iioImage = $null

    [void] initFields_IIOImageCacheable() {
    }
    [object] jinit_IIOImageCacheable_1($key_l) {
        $this.jinit_JObject_0()
        $this.initFields_IIOImageCacheable()
        $this.key = $key_l
        return $this
    }
    [object] getKey_0() {
        return $this.key
        return $null
    }
    [void] setBufferedImage_1($bufferedImage) {
        $this.setIioImage_1([IIOImage]::new().jinit_IIOImage_3($bufferedImage, $null, $null))
    }
    [object] getIioImage_0() {
        return $this.iioImage
        return $null
    }
    [void] setIioImage_1($iioImage_l) {
        $this.iioImage = $iioImage_l
    }
    [object] toString_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1([JR]::getClass($this).getName_0())
        $stringBuffer.append_1(' Reusable IIOImage')
        return $stringBuffer.toString_0()
        return $null
    }
}


