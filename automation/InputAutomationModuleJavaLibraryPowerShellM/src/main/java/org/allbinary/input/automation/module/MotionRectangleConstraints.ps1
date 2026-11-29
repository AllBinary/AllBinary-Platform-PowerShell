# Generated Code Do Not Modify
# package org.allbinary.input.automation.module

class MotionRectangleConstraints : JObject {
    static [string] $jinterfaces = ' MotionRectangleConstraintsInterface '
    [object] $minDimension = $null
    [object] $maxDimension = $null
    [object] $maxMotionRectangles = 0
    [object] $minArea = 0

    [void] initFields_MotionRectangleConstraints() {
    }
    [object] jinit_MotionRectangleConstraints_0() {
        $this.jinit_JObject_0()
        $this.initFields_MotionRectangleConstraints()
        return $this
    }
    [object] getMinDimension_0() {
        return $this.minDimension
        return $null
    }
    [object] getMaxDimension_0() {
        return $this.maxDimension
        return $null
    }
    [object] isTooSmall_1($rectangle) {
        if ((($rectangle.width -lt $this.getMinDimension_0().width) -or ($rectangle.height -lt $this.getMinDimension_0().height))) {
            return $true
        } else {
            return $false
        }
        return $null
    }
    [object] isAreaTooSmall_1($rectangle) {
        if (([JR]::imul($rectangle.width, $rectangle.height) -lt $this.getMinArea_0())) {
            return $true
        } else {
            return $false
        }
        return $null
    }
    [object] isTooBig_1($rectangle) {
        if ((($rectangle.width -gt $this.getMaxDimension_0().width) -or ($rectangle.height -gt $this.getMaxDimension_0().height))) {
            return $true
        } else {
            return $false
        }
        return $null
    }
    [object] isValid_3($frame, $bufferedImage, $rectangle) {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    [void] setMinDimension_1($minDimension_l) {
        $this.minDimension = $minDimension_l
    }
    [void] setMaxDimension_1($maxDimension_l) {
        $this.maxDimension = $maxDimension_l
    }
    [object] getMaxMotionRectangles_0() {
        return $this.maxMotionRectangles
        return $null
    }
    [void] setMaxMotionRectangles_1($maxMotionRectangles_l) {
        $this.maxMotionRectangles = $maxMotionRectangles_l
    }
    [object] getMinArea_0() {
        return $this.minArea
        return $null
    }
    [void] setMinArea_1($minArea_l) {
        $this.minArea = $minArea_l
    }
}


