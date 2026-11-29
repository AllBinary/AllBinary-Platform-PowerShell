# Generated Code Do Not Modify
# package org.allbinary.media.image.comparison.motion

class ConsolidateMotionRectangles : MotionRectangles {
    [object] $logUtil = $null
    static [object] $NAME = 'consolidatedMotionRectangles_'

    [void] initFields_ConsolidateMotionRectangles() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_ConsolidateMotionRectangles_1($motionRectangles) {
        $this.jinit_MotionRectangles_2([ConsolidateMotionRectangles]::NAME, $motionRectangles.getImageComparisonResult_0())
        $this.initFields_ConsolidateMotionRectangles()
        $vector = $motionRectangles.getVector_0()
        $size = $vector.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $motionRectangle = $vector.get_1($index)
            $vector.add_1($motionRectangle.clone_0())
        }
        $this.consolidateMotionRectangles_0()
        return $this
    }
    [void] consolidateMotionRectangles_0() {
        $vector = $this.getVector_0()
        $this.logUtil.putF_3(('Start - Size Before: ' + [JR]::str($vector.size_0())), $this, 'consolidateMotionRectangleConstraints')
        $removeVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $size = $vector.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $motionRectangle = $vector.get_1($index)
            $i = [JR]::i32($index + 1)
            for (; ($i -lt $vector.size_0()); $i++) {
                $motionRectangle2 = $vector.get_1($i)
                $rectangle = $motionRectangle.getRectangle_0()
                $rectangle2 = $motionRectangle2.getRectangle_0()
                $x2 = [JR]::i32($rectangle.x + $rectangle.width)
                $y2 = [JR]::i32($rectangle.y + $rectangle.height)
                $rightX = [JR]::i32($rectangle2.x + $rectangle2.width)
                $bottomY = [JR]::i32($rectangle2.y + $rectangle2.height)
                if ((((($rectangle.x -le $rectangle2.x) -and ($rectangle.y -le $rectangle2.y)) -and ($x2 -ge $rightX)) -and ($y2 -ge $bottomY))) {
                    $removeVector.add_1($motionRectangle2)
                }
            }
        }
        $this.remove_1($removeVector)
    }
    [void] remove_1($removeVector) {
        $vector = $this.getVector_0()
        $size = $removeVector.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $vector.remove_1($removeVector.get_1($index))
        }
    }
}


