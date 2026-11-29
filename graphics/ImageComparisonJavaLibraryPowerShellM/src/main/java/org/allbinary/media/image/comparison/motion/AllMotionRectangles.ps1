# Generated Code Do Not Modify
# package org.allbinary.media.image.comparison.motion

class AllMotionRectangles : MotionRectangles {
    static [object] $NAME = 'allMotionRectangles_'

    [void] initFields_AllMotionRectangles() {
    }
    [object] jinit_AllMotionRectangles_1($imageComparisonResult_l) {
        $this.jinit_MotionRectangles_2([AllMotionRectangles]::NAME, $imageComparisonResult_l)
        $this.initFields_AllMotionRectangles()
        $this.createMotionRectangles_1($imageComparisonResult_l)
        return $this
    }
    [void] createMotionRectangles_1($imageComparisonInfo) {
        $vector = $imageComparisonInfo.getNonMatchingPixelVector_0()
        $size = $vector.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $pixelDelta = $vector.get_1($index)
            $this.addPixelDeltaToAMotionRectangle_1($pixelDelta)
        }
    }
    [object] addPixelDeltaToExistingMotionRectangle_1($pixelDelta) {
        $vector = $this.getVector_0()
        $size = $vector.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $motionRectangle = $vector.get_1($index)
            if ($this.shouldPixelDeltaPartOfMotionRectangle_2($motionRectangle, $pixelDelta)) {
                $newWidth = [JR]::i32($pixelDelta.getPoint_0().getX_0() - $motionRectangle.getRectangle_0().x)
                $newHeight = [JR]::i32($pixelDelta.getPoint_0().getY_0() - $motionRectangle.getRectangle_0().y)
                if (($newWidth -lt $motionRectangle.getRectangle_0().width)) {
                    $newWidth = $motionRectangle.getRectangle_0().width
                }
                if (($newHeight -lt $motionRectangle.getRectangle_0().height)) {
                    $newHeight = $motionRectangle.getRectangle_0().height
                }
                $motionRectangle.getRectangle_0().setSize_2($newWidth, $newHeight)
                return $true
            }
        }
        return $false
        return $null
    }
    [void] addPixelDeltaToAMotionRectangle_1($pixelDelta) {
        if ((-not $this.addPixelDeltaToExistingMotionRectangle_1($pixelDelta))) {
            $newRectangle = [Rectangle]::new().jinit_Rectangle_4($pixelDelta.getPoint_0().getX_0(), $pixelDelta.getPoint_0().getY_0(), 1, 1)
            $motionRectangle = [MotionRectangle]::new().jinit_MotionRectangle_1($newRectangle)
            $motionRectangle.getPixelDeltaVector_0().add_1($pixelDelta)
            $this.getVector_0().add_1($motionRectangle)
        }
    }
    [object] shouldPixelDeltaPartOfMotionRectangle_2($motionRectangle, $pixelDelta) {
        $isPixelLeftOfTheRectangle = $false
        if (($motionRectangle.getRectangle_0().y -gt $pixelDelta.getPoint_0().getY_0())) {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('PixelAboveTheRectangle'))
        }
        if (($motionRectangle.getRectangle_0().x -gt $pixelDelta.getPoint_0().getX_0())) {
            $isPixelLeftOfTheRectangle = $true
        }
        if ((-not $isPixelLeftOfTheRectangle)) {
            return $this.isPixelDeltaLikelyPartOfMotionRectangle_2($motionRectangle, $pixelDelta)
        }
        return $false
        return $null
    }
    [object] isPixelDeltaLikelyPartOfMotionRectangle_2($motionRectangle, $pixelDelta) {
        $maxX = [JR]::i32($motionRectangle.getRectangle_0().x + $motionRectangle.getRectangle_0().width)
        $maxY = [JR]::i32($motionRectangle.getRectangle_0().y + $motionRectangle.getRectangle_0().height)
        $horizontalDistance = [JR]::i32($pixelDelta.getPoint_0().getX_0() - $maxX)
        $verticalDistance = [JR]::i32($pixelDelta.getPoint_0().getY_0() - $maxY)
        if ((($horizontalDistance -lt $this.MAX_PIXEL_DISTANCE_THRESHOLD) -and ($verticalDistance -lt $this.MAX_PIXEL_DISTANCE_THRESHOLD))) {
            return $true
        }
        return $false
        return $null
    }
}


