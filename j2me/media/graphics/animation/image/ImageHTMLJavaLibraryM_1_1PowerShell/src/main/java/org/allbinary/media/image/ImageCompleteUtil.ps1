# Generated Code Do Not Modify
# package org.allbinary.media.image

class ImageCompleteUtil : JObject {
    [object] $ISREADY = $null
    [object] $COMPLETE = $null
    static [object] $instance = $null

    static ImageCompleteUtil() {
        [ImageCompleteUtil]::instance = [ImageCompleteUtil]::new().jinit_ImageCompleteUtil_0()
    }

    [void] initFields_ImageCompleteUtil() {
        $this.ISREADY = 'isReady'
        $this.COMPLETE = 'Image loading complete for: '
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
    }
    [object] isReady_3($image, $name, $timeDelayHelper) {
        $playnImage = $image
        $playnCoreImage = $playnImage.getImage_0()
        if (((-not $playnCoreImage.isReady_0()) -or (($playnCoreImage.width_0() + $playnCoreImage.height_0()) -le 0))) {
            $this.handleTimeout_1($name)
            return $false
        }
        if ((-not $image.isReady_0())) {
            $image.init_1($image.getImage_0())
            if ((-not $image.isReady_0())) {
                [PreLogUtil]::put_3(('Waiting for Not Ready Image: ' + $image.getName_0()), $this, $this.ISREADY)
            }
        }
        $commonStrings = [CommonStrings]::getInstance_0()
        [PreLogUtil]::put_3(($this.COMPLETE + $image.getName_0()), $this, $commonStrings.SUCCESS)
        return $true
        return $null
    }
    [void] handleTimeout_1($name) {
    }
    [void] waitForAll_0() {
    }
}


