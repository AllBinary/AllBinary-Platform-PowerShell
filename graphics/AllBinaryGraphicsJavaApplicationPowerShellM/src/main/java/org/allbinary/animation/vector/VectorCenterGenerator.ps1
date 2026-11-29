# Generated Code Do Not Modify
# package org.allbinary.animation.vector

class VectorCenterGenerator : JObject {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $minX = 0
    [object] $minY = 0
    [object] $maxX = 0
    [object] $maxY = 0
    [object] $dx = 0
    [object] $dy = 0
    [object] $width = 0
    [object] $height = 0

    [void] initFields_VectorCenterGenerator() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.minX = [JInteger]::MAX_VALUE
        $this.minY = [JInteger]::MAX_VALUE
        $this.maxX = [JInteger]::MIN_VALUE
        $this.maxY = [JInteger]::MIN_VALUE
        $this.dx = 0
        $this.dy = 0
    }
    [object] jinit_VectorCenterGenerator_0() {
        $this.jinit_JObject_0()
        $this.initFields_VectorCenterGenerator()
        return $this
    }
    [void] calculate_1($hashMap) {
        $graphicItemArray = $hashMap.keySet_0().toArray_0()
        $size = $graphicItemArray.Length
        $index = 0
        for (; ($index -lt $size); $index++) {
            $item = $hashMap.get_1($graphicItemArray[$index])
            if (([JR]::eq($item.getName_0(), [LinesGraphicItem]::getStaticName_0()))) {
                $this.getInstance_1($item.getPointsInterface_0().getPoints_0())
            }
        }
        $this.logUtil.putF_3(((((((('minX: ' + [JR]::str($this.minX)) + ' minY: ') + [JR]::str($this.minY)) + ' maxX: ') + [JR]::str($this.maxX)) + ' maxY: ') + [JR]::str($this.maxY)), $this, $this.commonStrings.GET_INSTANCE)
        $this.setWidth_1([JR]::i32($this.maxX - $this.minX))
        $this.setHeight_1([JR]::i32($this.maxY - $this.minY))
        $max = $this.getWidth_0()
        if (($this.getHeight_0() -gt $max)) {
            $max = $this.getHeight_0()
        }
        $middle = [JR]::idiv($max, 2)
        $commonLabels = [CommonLabels]::getInstance_0()
        $s = [StringMaker]::new().jinit_StringMaker_0().append_1($commonLabels.WIDTH_LABEL).appendint_1($this.getWidth_0()).append_1($commonLabels.HEIGHT_LABEL).appendint_1($this.getHeight_0()).append_1(' max: ').appendint_1($max).append_1(' middle: ').appendint_1($middle).toString_0()
        $this.logUtil.putF_3($s, $this, $this.commonStrings.GET_INSTANCE)
        $currentMiddleX = [JR]::i32($this.minX + [JR]::idiv($this.getWidth_0(), 2))
        $currentMiddleY = [JR]::i32($this.minY + [JR]::idiv($this.getHeight_0(), 2))
        $this.dx = [JR]::i32($middle - $currentMiddleX)
        $this.dy = [JR]::i32($middle - $currentMiddleY)
    }
    [void] transform_1($hashMap) {
        $this.calculate_1($hashMap)
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1(' dx: ').appendint_1($this.dx).append_1(' dy: ').appendint_1($this.dy).toString_0(), $this, $this.commonStrings.GET_INSTANCE)
        $graphicItemArray = $hashMap.keySet_0().toArray_0()
        $size = $graphicItemArray.Length
        $index = 0
        for (; ($index -lt $size); $index++) {
            $item = $hashMap.get_1($graphicItemArray[$index])
            $list = [VectorCenterGenerator]::translate_3($item.getPointsInterface_0().getPoints_0(), $this.dx, $this.dy)
            $newPoints = [Points]::new().jinit_Points_0()
            $newPoints.addPoints_1($list)
            $item.setPointsInterface_1($newPoints)
        }
    }
    [void] getInstance_1($pointVector) {
        try {
            $size = $pointVector.size_0()
            $index = 0
            for (; ($index -lt $size); $index++) {
                $point = $pointVector.get_1($index)
                if (($point.getX_0() -lt $this.minX)) {
                    $this.minX = $point.getX_0()
                }
                if (($point.getX_0() -gt $this.maxX)) {
                    $this.maxX = $point.getX_0()
                }
                if (($point.getY_0() -lt $this.minY)) {
                    $this.minY = $point.getY_0()
                }
                if (($point.getY_0() -gt $this.maxY)) {
                    $this.maxY = $point.getY_0()
                }
            }
        } catch {
            $jcaughtN71807 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71807, [Exception])) {
                $e = $jcaughtN71807
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.GET_INSTANCE, $e)
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN71807
            }
        }
    }
    static [object] translate_3($list, $x, $y) {
        $graphicsPipe = [BasicGraphicsPipeline]::new().jinit_BasicGraphicsPipeline_1($list)
        $graphicsPipe.createMatrix_0()
        $graphicsPipe.translate_2($x, $y)
        return $graphicsPipe.getMatrix_0()
        return $null
    }
    [object] getWidth_0() {
        return $this.width
        return $null
    }
    [void] setWidth_1($width_l) {
        $this.width = $width_l
    }
    [object] getHeight_0() {
        return $this.height
        return $null
    }
    [void] setHeight_1($height_l) {
        $this.height = $height_l
    }
}


