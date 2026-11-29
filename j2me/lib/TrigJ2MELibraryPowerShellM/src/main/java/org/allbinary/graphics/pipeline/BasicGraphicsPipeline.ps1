# Generated Code Do Not Modify
# package org.allbinary.graphics.pipeline

class BasicGraphicsPipeline : JObject {
    [object] $pointBasicArrayList = $null
    [object] $noDecimalTrigTable = $null

    [void] initFields_BasicGraphicsPipeline() {
        $this.noDecimalTrigTable = [NoDecimalTrigTable]::getInstance_0()
    }
    [object] jinit_BasicGraphicsPipeline_1($points) {
        $this.jinit_JObject_0()
        $this.initFields_BasicGraphicsPipeline()
        $this.pointBasicArrayList = $points
        return $this
    }
    [void] setInitMatrix_1($points) {
        $this.pointBasicArrayList = $points
    }
    [void] createMatrix_0() {
    }
    [void] translate_2($x, $y) {
        $newBasicArrayList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $size = $this.pointBasicArrayList.size_0()
        $pointFactory = [PointFactory]::getInstance_0()
        $secondPoint = $null
        $index = 0
        for (; ($index -lt $size); $index++) {
            $secondPoint = $this.pointBasicArrayList.objectArray[$index]
            if (($secondPoint.getX_0() -ne 1000)) {
                $newBasicArrayList.add_1($pointFactory.createXY_2([JR]::i32($secondPoint.getX_0() + $x), [JR]::i32($secondPoint.getY_0() + $y)))
            } else {
                $newBasicArrayList.add_1($secondPoint)
            }
        }
        $this.pointBasicArrayList = $newBasicArrayList
    }
    [void] rotateToAngle_1($angle) {
        $this.rotate_1($angle.getValue_0())
    }
    [void] rotate_1($angle) {
        $newBasicArrayList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $secondPoint = $null
        $y = 0L
        $secondX = 0L
        $secondY = 0L
        $point = $null
        $pointFactory = [PointFactory]::getInstance_0()
        $size = $this.pointBasicArrayList.size_0()
        $sin = 0L
        $cos = 0L
        $index = 0
        for (; ($index -lt $size); $index++) {
            $secondPoint = $this.pointBasicArrayList.objectArray[$index]
            if (($secondPoint.getX_0() -ne 1000)) {
                $sin = $this.noDecimalTrigTable.sin_1($angle)
                $cos = $this.noDecimalTrigTable.cos_1($angle)
                $y = [JR]::lmul([long]($secondPoint.getY_0()), $sin)
                $secondX = [JR]::i64(([JR]::lmul([long]($secondPoint.getX_0()), $cos)) - $y)
                $secondY = [JR]::i64(([JR]::lmul([long]($secondPoint.getX_0()), $sin)) + ([JR]::lmul([long]($secondPoint.getY_0()), $cos)))
                $point = $pointFactory.createXY_2([JR]::idiv([JR]::i32($secondX), 10000), [JR]::idiv([JR]::i32($secondY), 10000))
                $newBasicArrayList.add_1($point)
            } else {
                $newBasicArrayList.add_1($secondPoint)
            }
        }
        $this.pointBasicArrayList = $newBasicArrayList
    }
    [void] mirror_1($width) {
        $pointFactory = [PointFactory]::getInstance_0()
        $halfWidth = (([int]$width -shr 1))
        $newBasicArrayList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $secondPoint = $null
        $newX = 0
        $point = $null
        $size = $this.pointBasicArrayList.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $secondPoint = $this.pointBasicArrayList.objectArray[$index]
            if (($secondPoint.getX_0() -ne 1000)) {
                $newX = 0
                if (($secondPoint.getX_0() -gt $halfWidth)) {
                    $newX = [JR]::i32($halfWidth - ([JR]::i32($secondPoint.getX_0() - $halfWidth)))
                } else {
                    $newX = [JR]::i32($halfWidth + ([JR]::i32($halfWidth - $secondPoint.getX_0())))
                }
                $point = $pointFactory.createXY_2($newX, $secondPoint.getY_0())
                $newBasicArrayList.add_1($point)
            } else {
                $newBasicArrayList.add_1($secondPoint)
            }
        }
        $this.pointBasicArrayList = $newBasicArrayList
    }
    [object] getMatrix_0() {
        return $this.pointBasicArrayList
        return $null
    }
}


