# Generated Code Do Not Modify
# package org.allbinary.animation

class VectorExplosionGenerator : JObject {
    [object] $RANDOM = $null
    [object] $ROTATION = $null
    [object] $vectorAnimationUtil = $null
    [object] $randomRotationFactory = $null
    static [object] $instance = $null

    static VectorExplosionGenerator() {
        [VectorExplosionGenerator]::instance = [VectorExplosionGenerator]::new().jinit_VectorExplosionGenerator_0()
    }

    [void] initFields_VectorExplosionGenerator() {
        $this.RANDOM = [VectorExplosionType]::new().jinit_VectorExplosionType_0()
        $this.ROTATION = [VectorExplosionType]::new().jinit_VectorExplosionType_0()
        $this.vectorAnimationUtil = [VectorAnimationUtil]::getInstance_0()
        $this.randomRotationFactory = [RandomRotationFactory]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [VectorExplosionGenerator]::instance
        return $null
    }
    [object] jinit_VectorExplosionGenerator_0() {
        $this.jinit_JObject_0()
        $this.initFields_VectorExplosionGenerator()
        return $this
    }
    [object] createList_3($list, $howMuch, $type) {
        $point = $null
        $size = $list.size_0()
        $points = [JR]::newArray2('int', $size, 2)
        $index = 0
        for (; ($index -lt $size); $index++) {
            $point = $list.objectArray[$index]
            $points[$index][0] = $point.getX_0()
            $points[$index][1] = $point.getY_0()
        }
        return $this.createListFromPoints_4($list, $points, $howMuch, $type)
        return $null
    }
    [object] getInstance_3($points, $howMuch, $type) {
        $pointsBasicArrayList = $this.getInstanceStartFrame_4($points, $howMuch, $type, $true)
        $tempBasicArrayList = $pointsBasicArrayList.objectArray[0]
        $newPoints = $this.vectorAnimationUtil.toAnimationArrayFromListOfPointListWithPointsPerFrame_2($pointsBasicArrayList, $tempBasicArrayList.size_0())
        return $newPoints
        return $null
    }
    [object] getInstanceStartFrame_4($points, $howMuch, $type, $startFrame) {
        try {
            $pointsBasicArrayList = [BasicArrayListS]::new().jinit_BasicArrayListS_1($howMuch)
            $pointsBasicArrayList.add_1($this.createPointsBasicArrayList_1($points))
            $frameIndex = 0
            $tempBasicArrayList = $null
            $pointBasicArrayList = $null
            while (($frameIndex -lt $howMuch)) {
                $tempBasicArrayList = $pointsBasicArrayList.objectArray[$frameIndex]
                $pointBasicArrayList = $this.createListFromPoints_4($tempBasicArrayList, $points, $howMuch, $type)
                $pointsBasicArrayList.add_1($pointBasicArrayList)
                $frameIndex++
            }
            if ((-not $startFrame)) {
                $pointsBasicArrayList.removeAt_1(0)
            }
            return $pointsBasicArrayList
        } catch {
            $jcaughtN68189 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68189, [Exception])) {
                $e = $jcaughtN68189
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN68189
            }
        }
        return $null
    }
    [object] createListFromPoints_4($tempBasicArrayList, $points, $howMuch, $type) {
        $index = 0
        $pointBasicArrayList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $sectionBasicArrayList = $null
        while (($index -lt $points.Length)) {
            $sectionBasicArrayList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
            while ((-not [JR]::eq($points[$index][0], 1000))) {
                $sectionBasicArrayList.add_1($tempBasicArrayList.objectArray[$index])
                $index++
                if (($index -ge $points.Length)) {
                    break
                }
            }
            $sectionBasicArrayList = [RandomTranslation]::getInstance_2($sectionBasicArrayList, $howMuch)
            if (([JR]::eq($type, $this.ROTATION))) {
                $sectionBasicArrayList = $this.randomRotationFactory.getInstanceList_2($sectionBasicArrayList, $howMuch)
            }
            $size = $sectionBasicArrayList.size_0()
            $index2 = 0
            for (; ($index2 -lt $size); $index2++) {
                $pointBasicArrayList.add_1($sectionBasicArrayList.objectArray[$index2])
            }
            if (($index -ge $points.Length)) {
                break
            } elseif (([JR]::eq($points[$index][0], 1000))) {
                $pointBasicArrayList.add_1($tempBasicArrayList.objectArray[$index])
                $index++
            }
        }
        return $pointBasicArrayList
        return $null
    }
    [object] createPointsBasicArrayList_1($points) {
        if (($points.Length -eq 0)) {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Not Points Provided'))
        }
        $firstPointBasicArrayList = [BasicArrayListS]::new().jinit_BasicArrayListS_1($points.Length)
        $pointFactory = [PointFactory]::getInstance_0()
        $index = 0
        for (; ($index -lt $points.Length); $index++) {
            $firstPointBasicArrayList.add_1($pointFactory.createXY_2($points[$index][0], $points[$index][1]))
        }
        return $firstPointBasicArrayList
        return $null
    }
}


