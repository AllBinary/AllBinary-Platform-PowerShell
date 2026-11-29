# Generated Code Do Not Modify
# package org.allbinary.media.image

class ImageCompleteUtil : JObject {
    [object] $timeDelayHelper = $null
    [object] $allTimeDelayHelper = $null
    static [object] $instance = $null

    static ImageCompleteUtil() {
        [ImageCompleteUtil]::instance = [ImageCompleteUtil]::new().jinit_ImageCompleteUtil_0()
    }

    [void] initFields_ImageCompleteUtil() {
        $this.timeDelayHelper = [TimeDelayHelper]::new().jinit_TimeDelayHelper_1(18000)
        $this.allTimeDelayHelper = [TimeDelayHelper]::new().jinit_TimeDelayHelper_1(120000)
    }

    [object] jinit_ImageCompleteUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_ImageCompleteUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [ImageCompleteUtil]::instance
        return $null
    }
    [void] waitForImage_2($image, $name) {
        $this.timeDelayHelper.setStartTime_0()
        $this.waitForATime_3($image, $name, $this.timeDelayHelper)
    }
    [object] isReady_3($image, $name, $timeDelayHelper_l) {
        $playnImage = $image
        if (((-not $playnImage.getImage_0().isReady_0()) -and ([JR]::eq(($playnImage.getImage_0().width_0() + $playnImage.getImage_0().height_0()), 0)))) {
            if ($timeDelayHelper_l.isTime_0()) {
                throw [JR]::throwable([Exception]::new().jinit_Exception_1(('isReady: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: ' + $name)))
            }
            return $false
        }
        return $true
        return $null
    }
    [void] waitForATime_3($image, $name, $timeDelayHelper_l) {
        $playnImage = $image
        while (((-not $playnImage.getImage_0().isReady_0()) -and ([JR]::eq(($playnImage.getImage_0().width_0() + $playnImage.getImage_0().height_0()), 0)))) {
            if ($timeDelayHelper_l.isTime_0()) {
                throw [JR]::throwable([Exception]::new().jinit_Exception_1(('waitFor: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: ' + $name)))
            }
        }
    }
    [void] waitForAll_0() {
        $this.allTimeDelayHelper.setStartTime_0()
        $hashtable = [GameFeatureImageCacheFactory]::getInstance_0().getHashtable_0()
        $objectArray = [HashtableUtil]::getInstance_0().getKeysAsArray_1($hashtable)
        $size = $objectArray.Length
        [PreLogUtil]::put_3(('Total: ' + [JR]::str($size)), $this, 'waitForAll')
        $index = 0
        for (; ($index -lt $size); $index++) {
            $this.waitForATime_3($hashtable.get_1($objectArray[$index]), $objectArray[$index], $this.allTimeDelayHelper)
        }
    }
}


