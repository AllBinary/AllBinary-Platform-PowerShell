# Generated Code Do Not Modify
# package org.allbinary.media.image.comparison.motion

class ConstrainedMotionRectangles : MotionRectangles {
    [object] $logUtil = $null
    [object] $motionRectangleConstraintsInterface = $null
    static [object] $NAME = 'constrainedMotionRectangles_'

    [void] initFields_ConstrainedMotionRectangles() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_ConstrainedMotionRectangles_2($motionRectangleConstraintsInterface_l, $motionRectangles) {
        $this.jinit_MotionRectangles_2([ConstrainedMotionRectangles]::NAME, $motionRectangles.getImageComparisonResult_0())
        $this.initFields_ConstrainedMotionRectangles()
        $this.setMotionRectangleConstraintsInterface_1($motionRectangleConstraintsInterface_l)
        return $this
    }
    [void] applyMotionRectangleConstraints_1($motionRectangles) {
        $this.logUtil.putF_3(('Start - Size Before: ' + [JR]::str($motionRectangles.getVector_0().size_0())), $this, 'applyMotionRectangleConstraints')
        $bufferedImageArray = $motionRectangles.getImageComparisonResult_0().getBufferedImages_0()
        $bufferedImage = $bufferedImageArray[1]
        $vector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $vector2 = $motionRectangles.getVector_0()
        $size = $vector2.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $motionRectangle = $vector2.get_1($index)
            $rectangle = $motionRectangle.getRectangle_0()
            $isTooSmall = $this.getMotionRectangleConstraintsInterface_0().isTooSmall_1($rectangle)
            if ($isTooSmall) {
                continue
            }
            $isAreaTooSmall = $this.getMotionRectangleConstraintsInterface_0().isAreaTooSmall_1($rectangle)
            if ($isAreaTooSmall) {
                continue
            }
            $isTooBig = $this.getMotionRectangleConstraintsInterface_0().isTooBig_1($rectangle)
            if ($isTooBig) {
                continue
            }
            $isValid = $this.getMotionRectangleConstraintsInterface_0().isValid_3($this.getImageComparisonResult_0().getFrameTwo_0(), $bufferedImage, $motionRectangle.getRectangle_0())
            if ((-not $isValid)) {
                continue
            }
            if (((((-not $isTooSmall) -and (-not $isAreaTooSmall)) -and (-not $isTooBig)) -and $isValid)) {
                $vector.add_1($motionRectangle)
            }
        }
        $this.setVector_1($vector)
    }
    [object] getMotionRectangleConstraintsInterface_0() {
        return $this.motionRectangleConstraintsInterface
        return $null
    }
    [void] setMotionRectangleConstraintsInterface_1($motionRectangleConstraintsInterface_l) {
        $this.motionRectangleConstraintsInterface = $motionRectangleConstraintsInterface_l
    }
}


