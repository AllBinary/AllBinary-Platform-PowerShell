# Generated Code Do Not Modify
# package org.allbinary.input.automation.module

class ImageComparatorConstraints : JObject {
    static [string] $jinterfaces = ' ImageComparatorConstraintsInterface '
    [object] $logUtil = $null
    [object] $avoidVector = $null
    [object] $maxNonMatchingPixelDeltas = 0
    [object] $doImageComparisonEveryNthFrame = 0

    [void] initFields_ImageComparatorConstraints() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_ImageComparatorConstraints_1($doImageComparisonEveryNthFrame_l) {
        $this.jinit_JObject_0()
        $this.initFields_ImageComparatorConstraints()
        $this.doImageComparisonEveryNthFrame = $doImageComparisonEveryNthFrame_l
        $this.setAvoidVector_1([BasicArrayListD]::new().jinit_BasicArrayListD_0())
        return $this
    }
    [object] getAvoidVector_0() {
        return $this.avoidVector
        return $null
    }
    [object] isColorAllowed_3($frame, $point, $color) {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    [object] isCollisionWithAvoidRectangles_1([object]$rectangle) {
        $isCollsionWithAvoidRectangles = $false
        $avoidVector_l = $this.getAvoidVector_0()
        $size = $avoidVector_l.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $avoidRectangle = $avoidVector_l.get_1($index)
            if ([RectangleCollisionUtil]::isCollision_2($avoidRectangle, $rectangle)) {
                $isCollsionWithAvoidRectangles = $true
            }
        }
        return $isCollsionWithAvoidRectangles
        return $null
    }
    [object] isCollisionWithAvoidRectangles_1([object]$point) {
        $isCollsionWithAvoidRectangles = $false
        $avoidVector_l = $this.getAvoidVector_0()
        $size = $avoidVector_l.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $avoidRectangle = $avoidVector_l.get_1($index)
            if ([RectangleCollisionUtil]::isCollision_2($avoidRectangle, $point)) {
                $isCollsionWithAvoidRectangles = $true
                break
            }
        }
        return $isCollsionWithAvoidRectangles
        return $null
    }
    [void] setAvoidVector_1($avoidVector_l) {
        $this.avoidVector = $avoidVector_l
    }
    [object] getMaxNonMatchingPixelDeltas_0() {
        return $this.maxNonMatchingPixelDeltas
        return $null
    }
    [void] setMaxNonMatchingPixelDeltas_1($maxNonMatchingPixelDeltas_l) {
        $this.maxNonMatchingPixelDeltas = $maxNonMatchingPixelDeltas_l
    }
    [object] isFrameAllowed_1($frame) {
        $remainder = ((([JR]::i32($frame + 1)) % $this.doImageComparisonEveryNthFrame))
        $this.logUtil.putF_3((((((' Frame: ' + [JR]::str($frame)) + ' remainder: ') + [JR]::str($remainder)) + ' this.doImageComparisonEveryNthFrame: ') + [JR]::str($this.doImageComparisonEveryNthFrame)), $this, 'isCollisionWithAvoidRectangles')
        if (($remainder -eq 0)) {
            return $true
        } else {
            return $false
        }
        return $null
    }
    [object] isImageValid_1($bufferedImage) {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    [void] log_0() {
        $avoidVector_l = $this.getAvoidVector_0()
        $size = $avoidVector_l.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $avoidRectangle = $avoidVector_l.get_1($index)
            $this.logUtil.putF_3(('Avoid Rectangle: ' + [JR]::str($avoidRectangle)), $this, 'log')
        }
    }
}


