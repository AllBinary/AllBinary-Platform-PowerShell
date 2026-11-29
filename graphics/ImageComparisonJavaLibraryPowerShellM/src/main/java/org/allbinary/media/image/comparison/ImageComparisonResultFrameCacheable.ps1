# Generated Code Do Not Modify
# package org.allbinary.media.image.comparison

class ImageComparisonResultFrameCacheable : JObject {
    static [string] $jinterfaces = ' CacheableInterface '
    [object] $frame = $null
    [object] $imageComparisonResult = $null

    [void] initFields_ImageComparisonResultFrameCacheable() {
    }
    [object] jinit_ImageComparisonResultFrameCacheable_2($imageComparisonResult_l, $frame_l) {
        $this.jinit_JObject_0()
        $this.initFields_ImageComparisonResultFrameCacheable()
        $this.setImageComparisonResult_1($imageComparisonResult_l)
        $this.frame = $frame_l
        return $this
    }
    [object] getKey_0() {
        return $this.frame
        return $null
    }
    [object] getFrame_0() {
        return $this.frame
        return $null
    }
    [void] setFrame_1($frame_l) {
        $this.frame = $frame_l
    }
    [object] getImageComparisonResult_0() {
        return $this.imageComparisonResult
        return $null
    }
    [void] setImageComparisonResult_1($imageComparisonResult_l) {
        $this.imageComparisonResult = $imageComparisonResult_l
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


