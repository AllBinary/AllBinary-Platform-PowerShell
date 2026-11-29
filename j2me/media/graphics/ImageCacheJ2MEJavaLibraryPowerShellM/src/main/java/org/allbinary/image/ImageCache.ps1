# Generated Code Do Not Modify
# package org.allbinary.image

class ImageCache : ImageCacheBase {
    [object] $commonStrings = $null
    [object] $tsUtil = $null
    static [object] $NULL_IMAGE_CACHE = $null

    static ImageCache() {
        [ImageCache]::NULL_IMAGE_CACHE = [ImageCache]::new().jinit_ImageCache_0()
    }

    [void] initFields_ImageCache() {
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.tsUtil = [TsUtil]::getInstance_0()
    }
    [object] jinit_ImageCache_0() {
        $this.jinit_ImageCacheBase_0()
        $this.initFields_ImageCache()
        return $this
    }
    [void] addListener_1($renderer) {
    }
    [object] getIndex_1($key) {
        $gdResources = [GDResources]::getInstance_0()
        $resourceStringArray = $gdResources.resourceStringArray
        $size_l = $resourceStringArray.Length
        $index = 0
        for (; ($index -lt $size_l); $index++) {
            if (([JR]::eq($resourceStringArray[$index], $key))) {
                return $index
            }
        }
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1('unable to find key: ').append_1([StringUtil]::getInstance_0().toString_1($key)).toString_0(), $this, $this.commonStrings.RUN)
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    [object] get_3($caller, $width, $height) {
        $foundIndex = $this.getIndexWH_2($width, $height)
        $image = $this.getFromAvailable_3($foundIndex, $width, $height)
        if (([JR]::eq($image, [NullImage]::NULL_IMAGE))) {
            $this.volume = ($this.volume + [JR]::imul($width, $height))
            if (($this.volume -gt 32000)) {
                $this.tsUtil.gc_0()
                $this.volume = 0
            }
            $image = $this.createImage_3($caller, $width, $height)
            $widths_l = $this.widths
            if (($this.nextIndex -gt [JR]::i32($widths_l.Length - 1))) {
                if (($foundIndex -eq [JR]::i32(-1))) {
                    $foundIndex = $this.nextIndex
                    $widths_l[$this.nextIndex] = $width
                    $this.heights[$this.nextIndex] = $height
                    $this.nextIndex++
                }
                $this.listOfList[$foundIndex].add_1($image)
            }
        }
        return $image
        return $null
    }
    [object] getWithKey_1($key) {
        $image = $this.getImage_1($key)
        if (([JR]::eq($image, [NullImage]::NULL_IMAGE))) {
            $resourceUtil = [ResourceUtil]::getInstance_0()
            $resourceInputStream = $resourceUtil.getResourceAsStream_1($key)
            if (([JR]::isNull($resourceInputStream))) {
                throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_1([StringMaker]::new().jinit_StringMaker_0().append_1('Image resource is not available for key: ').append_1([StringUtil]::getInstance_0().toString_1($key)).toString_0()))
            }
            try {
                $image = $this.createImageFromInputStream_2($key, $resourceInputStream)
            } catch {
                $jcaughtN76778 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN76778, [Exception])) {
                    $e = $jcaughtN76778
                $this.logUtil.put_4('Exception: Trying Again After GC', $this, $this.commonStrings.GET, $e)
                $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1('InputStream: ').append_1([StringUtil]::getInstance_0().toString_1($resourceInputStream)).toString_0(), $this, $this.commonStrings.GET)
                $this.tsUtil.gc_0()
                $this.tsUtil.gc_0()
                $this.logUtil.putF_3([Memory]::getInfo_0(), $this, $this.commonStrings.GET)
                [Thread]::sleep_1(100)
                $image = $this.createImageFromInputStream_2($key, $resourceInputStream)
                } else {
                    throw $jcaughtN76778
                }
            }
            if ([J2MEUtil]::isHTML_0()) {
            } else {
                $resourceInputStream.close_0()
            }
            $this.hashtable.put_2($key, $image)
        }
        return $image
        return $null
    }
    [void] loadImageForAnimation_0() {
    }
    [void] progressEnded_0() {
    }
    [void] runTask_0() {
    }
    [object] isLazy_0() {
        return $false
        return $null
    }
}


