# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.generic.constraints

class NoMotionRectangleConstraints : MotionRectangleConstraints {

    [void] initFields_NoMotionRectangleConstraints() {
    }
    [object] jinit_NoMotionRectangleConstraints_0() {
        $this.jinit_MotionRectangleConstraints_0()
        $this.initFields_NoMotionRectangleConstraints()
        $this.setMinDimension_1([Dimension]::new().jinit_Dimension_2(0, 0))
        $this.setMinArea_1(0)
        $this.setMaxDimension_1([Dimension]::new().jinit_Dimension_2([JInteger]::MAX_VALUE, [JInteger]::MAX_VALUE))
        $this.setMaxMotionRectangles_1([JInteger]::MAX_VALUE)
        return $this
    }
    [object] isValid_3($frame, $bufferedImage, $rectangle) {
        return $true
        return $null
    }
}


