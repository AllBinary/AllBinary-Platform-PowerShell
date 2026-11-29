# Generated Code Do Not Modify
# package org.allbinary.media.image.cache

class BufferedImageInfoFactory : JObject {
    static [object] $hashMap = $null

    static BufferedImageInfoFactory() {
        [BufferedImageInfoFactory]::hashMap = [StdUtil]::getInstance_0().createHashMap_0()
    }

    [void] initFields_BufferedImageInfoFactory() {
    }
    [object] jinit_BufferedImageInfoFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_BufferedImageInfoFactory()
        return $this
    }
    static [object] getInstance_3($width, $height, $type) {
        $stringbuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringbuffer.appendint_1($width)
        $stringbuffer.appendint_1($height)
        $stringbuffer.appendint_1($type)
        $key = $stringbuffer.toString_0()
        $bufferedImageInfo = [BufferedImageInfoFactory]::hashMap.get_1($key)
        if (([JR]::isNull($bufferedImageInfo))) {
            $bufferedImageInfo = [BufferedImageInfo]::new().jinit_BufferedImageInfo_3($width, $height, $type)
            [BufferedImageInfoFactory]::hashMap.put_2($key, $bufferedImageInfo)
        }
        return $bufferedImageInfo
        return $null
    }
}


