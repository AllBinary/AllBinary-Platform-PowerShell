# Generated Code Do Not Modify
# package org.allbinary.animation

class VectorAnimationUtil : JObject {
    static [object] $instance = $null

    static VectorAnimationUtil() {
        [VectorAnimationUtil]::instance = [VectorAnimationUtil]::new().jinit_VectorAnimationUtil_0()
    }

    [void] initFields_VectorAnimationUtil() {
    }
    static [object] getInstance_0() {
        return [VectorAnimationUtil]::instance
        return $null
    }
    [object] jinit_VectorAnimationUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_VectorAnimationUtil()
        return $this
    }
    [object] toAnimationArrayFromListOfPointListWithPointsPerFrame_2($vector, $pointsPerFrame) {
        $size = $vector.size_0()
        $points = [JR]::newArray3('int', $size, $pointsPerFrame, 2)
        $nextBasicArrayList = $null
        $framePoints = $null
        $index = 0
        for (; ($index -lt $size); $index++) {
            $nextBasicArrayList = $vector.objectArray[$index]
            $framePoints = $this.toFrameArrayFromPointBasicArrayList_1($nextBasicArrayList)
            $pointIndex = 0
            for (; ($pointIndex -lt $framePoints.Length); $pointIndex++) {
                $points[$index][$pointIndex][0] = $framePoints[$pointIndex][0]
                $points[$index][$pointIndex][1] = $framePoints[$pointIndex][1]
            }
        }
        return $points
        return $null
    }
    [object] toAnimationArrayFromListOfPointList_1($vector) {
        $size = $vector.size_0()
        $points = [JR]::newArray3('int', $size, 0, 0)
        $nextBasicArrayList = $null
        $framePoints = $null
        $index = 0
        for (; ($index -lt $size); $index++) {
            $nextBasicArrayList = $vector.objectArray[$index]
            $framePoints = $this.toFrameArrayFromPointBasicArrayList_1($nextBasicArrayList)
            $points[$index] = [JR]::newArray2('int', $framePoints.Length, 2)
            $pointIndex = 0
            for (; ($pointIndex -lt $framePoints.Length); $pointIndex++) {
                $points[$index][$pointIndex][0] = $framePoints[$pointIndex][0]
                $points[$index][$pointIndex][1] = $framePoints[$pointIndex][1]
            }
        }
        return $points
        return $null
    }
    [object] toFrameArrayFromPointBasicArrayList_1($list) {
        $points = [JR]::newArray2('int', $list.size_0(), 2)
        $size = $list.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $nextPoint = $list.objectArray[$index]
            $points[$index][0] = $nextPoint.getX_0()
            $points[$index][1] = $nextPoint.getY_0()
        }
        return $points
        return $null
    }
}


