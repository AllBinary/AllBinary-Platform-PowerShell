# Generated Code Do Not Modify
# package org.allbinary.media.image

class ImageWaitCompleteUtil : ImageCompleteUtil {
    [object] $logUtil = $null
    [object] $timeDelayHelper = $null
    [object] $allTimeDelayHelper = $null

    [void] initFields_ImageWaitCompleteUtil() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.timeDelayHelper = [TimeDelayHelper]::new().jinit_TimeDelayHelper_1(18000)
        $this.allTimeDelayHelper = [TimeDelayHelper]::new().jinit_TimeDelayHelper_1(120000)
    }
    [object] jinit_ImageWaitCompleteUtil_0() {
        $this.jinit_ImageCompleteUtil_0()
        $this.initFields_ImageWaitCompleteUtil()
        return $this
    }
    [void] waitForImage_2($image, $name) {
        $this.timeDelayHelper.setStartTimeTNT_0()
        $this.waitForATime_3($image, $name, $this.timeDelayHelper)
    }
    [void] handleTimeout_1($name) {
        if ($this.timeDelayHelper.isTimeTNT_0()) {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1(('isReady: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: ' + $name)))
        }
    }
    [void] waitForATime_3($image, $name, $timeDelayHelper_l) {
        $playnImage = $image
        $playnCoreImage = $playnImage.getImage_0()
        while (((-not $playnCoreImage.isReady_0()) -or (($playnCoreImage.width_0() + $playnCoreImage.height_0()) -le 0))) {
            if ($timeDelayHelper_l.isTimeTNT_0()) {
                throw [JR]::throwable([Exception]::new().jinit_Exception_1(('waitFor: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: ' + $name)))
            }
        }
        if ((-not $image.isReady_0())) {
            $image.init_1($image.getImage_0())
        }
    }
    [void] waitForAll_0() {
        $this.allTimeDelayHelper.setStartTimeTNT_0()
        $hashtable = [GameFeatureImageCacheFactory]::getInstance_0().getHashtableP_0()
        $objectArray = [HashtableUtil]::getInstance_0().getKeysAsArray_1($hashtable)
        $size = $objectArray.Length
        [PreLogUtil]::put_3(('Image Total: ' + [JR]::str($size)), $this, 'waitForAll')
        $index = 0
        for (; ($index -lt $size); $index++) {
            $this.waitForATime_3($hashtable.get_1($objectArray[$index]), $objectArray[$index], $this.allTimeDelayHelper)
        }
    }
}


