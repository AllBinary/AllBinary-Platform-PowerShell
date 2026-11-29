# Generated Code Do Not Modify
# package org.allbinary.animation

class VectorRotationGenerator : JObject {
    [object] $logUtil = $null
    [object] $vectorAnimationUtil = $null
    [object] $angleFactory = $null
    static [object] $instance = $null

    static VectorRotationGenerator() {
        [VectorRotationGenerator]::instance = [VectorRotationGenerator]::new().jinit_VectorRotationGenerator_0()
    }

    [void] initFields_VectorRotationGenerator() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.vectorAnimationUtil = [VectorAnimationUtil]::getInstance_0()
        $this.angleFactory = [AngleFactory]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [VectorRotationGenerator]::instance
        return $null
    }
    [object] jinit_VectorRotationGenerator_0() {
        $this.jinit_JObject_0()
        $this.initFields_VectorRotationGenerator()
        return $this
    }
    [object] getInstance_1($vectorRotationInfo) {
        return $this.getInstanceFrames_4($vectorRotationInfo.getWidth_0(), $vectorRotationInfo.getHeight_0(), $vectorRotationInfo.getPoints_0(), $vectorRotationInfo.getTotalFrames_0())
        return $null
    }
    [object] getInstanceFrames_4($width, $height, $points, $frames) {
        try {
            $totalAngle = $this.angleFactory.TOTAL_ANGLE
            $angleIncrement = [JR]::idiv($totalAngle, $frames)
            $pointsBasicArrayList = [BasicArrayListS]::new().jinit_BasicArrayListS_1([JR]::idiv($totalAngle, $angleIncrement))
            $pointBasicArrayList = [BasicArrayListS]::new().jinit_BasicArrayListS_1($points.Length)
            $pointFactory = [PointFactory]::getInstance_0()
            $size = $points.Length
            $index = 0
            for (; ($index -lt $size); $index++) {
                $pointBasicArrayList.add_1($pointFactory.createXY_2($points[$index][0], $points[$index][1]))
            }
            $index = 0
            while (($index -lt $totalAngle)) {
                $pointsBasicArrayList.add_1($this.getListAtAngle_4($width, $height, $pointBasicArrayList, $this.angleFactory.getAt_1($index)))
                $index = [JR]::i32($index + $angleIncrement)
            }
            $newPoints = $this.vectorAnimationUtil.toAnimationArrayFromListOfPointListWithPointsPerFrame_2($pointsBasicArrayList, $pointBasicArrayList.size_0())
            return $newPoints
        } catch {
            $jcaughtN69014 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69014, [Exception])) {
                $e = $jcaughtN69014
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.GET_INSTANCE, $e)
            return [NullUtil]::getInstance_0().NULL_INT_ARRAY_ARRAY_ARRAY
            } else {
                throw $jcaughtN69014
            }
        }
        return $null
    }
    [object] getListAtAngle_4($width, $height, $pointBasicArrayList, $angle) {
        $graphicsPipe = [BasicGraphicsPipeline]::new().jinit_BasicGraphicsPipeline_1($pointBasicArrayList)
        $graphicsPipe.createMatrix_0()
        $graphicsPipe.translate_2([JR]::i32(-(([int]$width -shr 1))), [JR]::i32(-(([int]$height -shr 1))))
        $graphicsPipe.rotateToAngle_1($angle)
        $graphicsPipe.translate_2((([int]$width -shr 1)), (([int]$height -shr 1)))
        return $graphicsPipe.getMatrix_0()
        return $null
    }
}


