# Generated Code Do Not Modify
# package org.allbinary.media.image.comparison.motion

class MotionRectangles : JObject {
    [object] $name = $null
    [object] $rectangleVector = $null
    [object] $imageComparisonResult = $null
    [object] $MAX_PIXEL_DISTANCE_THRESHOLD = 0

    [void] initFields_MotionRectangles() {
        $this.MAX_PIXEL_DISTANCE_THRESHOLD = 2
    }
    [object] jinit_MotionRectangles_2($name_l, $imageComparisonResult_l) {
        $this.jinit_JObject_0()
        $this.initFields_MotionRectangles()
        $this.name = $name_l
        $this.setImageComparisonResult_1($imageComparisonResult_l)
        $this.setVector_1([BasicArrayListD]::new().jinit_BasicArrayListD_0())
        return $this
    }
    [object] getVector_0() {
        return $this.rectangleVector
        return $null
    }
    [void] setVector_1($rectangleVector_l) {
        $this.rectangleVector = $rectangleVector_l
    }
    [object] getName_0() {
        return $this.name
        return $null
    }
    [object] getImageComparisonResult_0() {
        return $this.imageComparisonResult
        return $null
    }
    [void] setImageComparisonResult_1($imageComparisonResult_l) {
        $this.imageComparisonResult = $imageComparisonResult_l
    }
}


