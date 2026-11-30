# Generated Code Do Not Modify
# package org.allbinary.animation

class VectorMirrorGenerator : JObject {
    [object] $logUtil = $null
    [object] $vectorAnimationUtil = $null
    static [object] $instance = $null

    static VectorMirrorGenerator() {
        [VectorMirrorGenerator]::instance = [VectorMirrorGenerator]::new().jinit_VectorMirrorGenerator_0()
    }

    [void] initFields_VectorMirrorGenerator() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.vectorAnimationUtil = [VectorAnimationUtil]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [VectorMirrorGenerator]::instance
        return $null
    }
    [object] jinit_VectorMirrorGenerator_0() {
        $this.jinit_JObject_0()
        $this.initFields_VectorMirrorGenerator()
        return $this
    }
    [object] getInstance_2([array]$points, [int]$width) {
        try {
            $pointFactory = [PointFactory]::getInstance_0()
            $pointBasicArrayList = $null
            $nextPoints = $null
            $size2 = 0
            $size = $points.Length
            $pointsBasicArrayList = [BasicArrayListS]::new().jinit_BasicArrayListS_1($size)
            $frame = 0
            for (; ($frame -lt $size); $frame++) {
                $nextPoints = $points[$frame]
                $size2 = $nextPoints.Length
                $pointBasicArrayList = [BasicArrayListS]::new().jinit_BasicArrayListS_1($size2)
                $index = 0
                for (; ($index -lt $size2); $index++) {
                    $pointBasicArrayList.add_1($pointFactory.createXY_2($nextPoints[$index][0], $nextPoints[$index][1]))
                }
                $pointsBasicArrayList.add_1($pointBasicArrayList)
            }
            $index = 0
            for (; ($index -lt $points.Length); $index++) {
                $pointsBasicArrayList.add_1($this.getInstance_2($pointsBasicArrayList.objectArray[$index], $width))
            }
            $newPoints = $this.vectorAnimationUtil.toAnimationArrayFromListOfPointList_1($pointsBasicArrayList)
            return $newPoints
        } catch {
            $jcaughtN67166 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN67166, [Exception])) {
                $e = $jcaughtN67166
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.GET_INSTANCE, $e)
            return [NullUtil]::getInstance_0().NULL_INT_ARRAY_ARRAY_ARRAY
            } else {
                throw $jcaughtN67166
            }
        }
        return $null
    }
    [object] getInstance_2([object]$pointBasicArrayList, [int]$width) {
        $graphicsPipe = [BasicGraphicsPipeline]::new().jinit_BasicGraphicsPipeline_1($pointBasicArrayList)
        $graphicsPipe.createMatrix_0()
        $graphicsPipe.mirror_1($width)
        return $graphicsPipe.getMatrix_0()
        return $null
    }
}


