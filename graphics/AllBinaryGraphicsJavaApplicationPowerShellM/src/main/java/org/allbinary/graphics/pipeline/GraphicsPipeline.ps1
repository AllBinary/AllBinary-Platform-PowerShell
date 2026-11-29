# Generated Code Do Not Modify
# package org.allbinary.graphics.pipeline

class GraphicsPipeline : BasicGraphicsPipeline {

    [void] initFields_GraphicsPipeline() {
    }
    [object] jinit_GraphicsPipeline_1($points) {
        $this.jinit_BasicGraphicsPipeline_1($points)
        $this.initFields_GraphicsPipeline()
        return $this
    }
    [void] rotateTheta_1($aTheta) {
        $newVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $size = $this.pointBasicArrayList.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $secondPoint = $this.pointBasicArrayList.get_1($index)
            $secondX = ((([double]($secondPoint.getX_0()) * [JMath]::cos_1($aTheta))) - (([double]($secondPoint.getY_0()) * [JMath]::sin_1($aTheta))))
            $secondY = ((([double]($secondPoint.getX_0()) * [JMath]::sin_1($aTheta))) + (([double]($secondPoint.getY_0()) * [JMath]::cos_1($aTheta))))
            $point = [PointFactory]::getInstance_0().createXY_2(([JR]::d2i($secondX)), ([JR]::d2i($secondY)))
            $newVector.add_1($point)
        }
        $this.pointBasicArrayList = $newVector
    }
}


