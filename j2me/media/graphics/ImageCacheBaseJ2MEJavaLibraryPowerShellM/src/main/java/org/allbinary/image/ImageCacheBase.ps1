# Generated Code Do Not Modify
# package org.allbinary.image

class ImageCacheBase : JObject {
    [object] $logUtil = $null
    [object] $imageFactory = $null
    [object] $hashtable = $null
    [object] $SIZE = 0
    [object] $widths = $null
    [object] $heights = $null
    [object] $listOfList = $null
    [object] $availableListOfList = $null
    [object] $volume = 0
    [object] $nextIndex = 0

    [void] initFields_ImageCacheBase() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.imageFactory = [ImageFactory]::getInstance_0()
        $this.hashtable = [StdUtil]::getInstance_0().createHashtable_0()
        $this.SIZE = 128
        $this.widths = [int[]]::new($this.SIZE)
        $this.heights = [int[]]::new($this.SIZE)
        $this.listOfList = [object[]]::new($this.SIZE)
        $this.availableListOfList = [object[]]::new($this.SIZE)
        $this.volume = 0
        $this.nextIndex = 0
    }
    [object] jinit_ImageCacheBase_0() {
        $this.jinit_JObject_0()
        $this.initFields_ImageCacheBase()
        $index = [JR]::i32($this.listOfList.Length - 1)
        for (; ($index -ge 0); $index--) {
            $this.listOfList[$index] = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        }
        $index = [JR]::i32($this.availableListOfList.Length - 1)
        for (; ($index -ge 0); $index--) {
            $this.availableListOfList[$index] = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        }
        return $this
    }
    [object] getImage_1($resourceId) {
        $imageCanBeNull = $this.hashtable.get_1($resourceId)
        if (([JR]::isNull($imageCanBeNull))) {
            return [NullImage]::NULL_IMAGE
        }
        return $imageCanBeNull
        return $null
    }
    [void] releaseAll_0() {
        $index = [JR]::i32($this.listOfList.Length - 1)
        for (; ($index -ge 0); $index--) {
            $this.availableListOfList[$index].clear_0()
            $this.availableListOfList[$index].addAllList_1($this.listOfList[$index])
        }
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1('ImageCache: ').append_1($this.toString_0()).toString_0(), $this, 'releaseAll')
    }
    [object] getIndexWH_2($width, $height) {
        $foundIndex = [JR]::i32(-1)
        $size_l = $this.widths.Length
        $index = 0
        for (; ($index -lt $size_l); $index++) {
            if ((($this.widths[$index] -eq $width) -and ($this.heights[$index] -eq $height))) {
                $foundIndex = $index
                return $foundIndex
            }
        }
        return $foundIndex
        return $null
    }
    [object] getFromAvailable_3($foundIndex, $width, $height) {
        if (($foundIndex -ne [JR]::i32(-1))) {
            if (($this.availableListOfList[$foundIndex].size_0() -gt 0)) {
                $list = $this.availableListOfList[$foundIndex]
                return $list.removeAt_1([JR]::i32($list.size_0() - 1))
            }
        }
        return [NullImage]::NULL_IMAGE
        return $null
    }
    [object] get_3($caller, $width, $height) {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    [object] getWithKey_1($key) {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    [object] createImage_3($caller, $width, $height) {
        return $this.imageFactory.createImage_3($caller, $width, $height)
        return $null
    }
    [object] createImageFromInputStream_2($key, $inputStream) {
        return $this.imageFactory.createImageFromInputStream_2($key, $inputStream)
        return $null
    }
    [object] toString_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $index = [JR]::i32($this.nextIndex - 1)
        for (; ($index -ge 0); $index--) {
            $width = $this.widths[$index]
            $height = $this.heights[$index]
            $total = $this.listOfList[$index].size_0()
            $totalAvailable = $this.availableListOfList[$index].size_0()
            $stringBuffer.append_1(' w: ')
            $stringBuffer.appendint_1($width)
            $stringBuffer.append_1(' h: ')
            $stringBuffer.appendint_1($height)
            $stringBuffer.append_1([CommonSeps]::getInstance_0().SPACE)
            $stringBuffer.append_1([CommonLabels]::getInstance_0().TOTAL_LABEL)
            $stringBuffer.appendint_1($total)
            $stringBuffer.append_1(' available: ')
            $stringBuffer.appendint_1($totalAvailable)
        }
        return $stringBuffer.toString_0()
        return $null
    }
    [object] getHashtableP_0() {
        return $this.hashtable
        return $null
    }
    [void] init_1($image) {
    }
    [void] initProgress_0() {
    }
}


