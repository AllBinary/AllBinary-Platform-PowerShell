# Generated Code Do Not Modify
# package org.allbinary.image

class ImageCache : ImageCacheBase {
    [object] $commonStrings = $null
    [object] $systemWrapper = $null
    [object] $tsUtil = $null
    static [object] $NULL_IMAGE_CACHE = $null

    static ImageCache() {
        [ImageCache]::NULL_IMAGE_CACHE = [ImageCache]::new().jinit_ImageCache_0()
    }

    [void] initFields_ImageCache() {
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.systemWrapper = [ABSystemWrapper]::getInstance_0()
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
            if (($foundIndex -eq [JR]::i32(-1))) {
                $foundIndex = $this.nextIndex
                $this.widths[$this.nextIndex] = $width
                $this.heights[$this.nextIndex] = $height
                $this.nextIndex++
            }
            $this.listOfList[$foundIndex].add_1($image)
        }
        return $image
        return $null
    }
    [object] getWithKey_1($key) {
        $resourceUtil = [ResourceUtil]::getInstance_0()
        $resourceId = $resourceUtil.getResourceId_1($key)
        $image = $this.getImage_1($resourceId)
        if (([JR]::eq($image, [NullImage]::NULL_IMAGE))) {
            $inputStream = $resourceUtil.getResourceAsStream_1($key)
            try {
                $this.logUtil.putF_3([Memory]::getInfo_0(), $this, $this.commonStrings.GET)
                $image = $this.createImageFromInputStream_2($key, $inputStream)
            } catch {
                $jcaughtN76622 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN76622, [Exception])) {
                    $e = $jcaughtN76622
                $this.logUtil.put_4('Exception: Trying Again After GC', $this, $this.commonStrings.GET, $e)
                $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1('InputStream: ').append_1([StringUtil]::getInstance_0().toString_1($inputStream)).toString_0(), $this, $this.commonStrings.GET)
                $this.tsUtil.gc_0()
                $this.tsUtil.gc_0()
                $this.logUtil.putF_3([Memory]::getInfo_0(), $this, $this.commonStrings.GET)
                [Thread]::sleep_1(100)
                $image = $this.createImageFromInputStream_2($key, $inputStream)
                } else {
                    throw $jcaughtN76622
                }
            }
            $inputStream.close_0()
            $this.hashtable.put_2($resourceId, $image)
        }
        return $image
        return $null
    }
    [void] runTask_0() {
    }
    [object] isLazy_0() {
        return $false
        return $null
    }
}


