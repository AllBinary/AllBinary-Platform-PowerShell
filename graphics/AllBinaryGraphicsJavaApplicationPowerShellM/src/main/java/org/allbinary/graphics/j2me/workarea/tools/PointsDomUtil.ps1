# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.workarea.tools

class PointsDomUtil : JObject {
    [object] $LINES = $null
    [object] $POINTONE = $null
    [object] $POINTTWO = $null
    [object] $ROTATEDPOINTONE = $null
    [object] $ROTATEDPOINTTWO = $null
    [object] $LINE = $null
    static [object] $instance = $null

    static PointsDomUtil() {
        [PointsDomUtil]::instance = [PointsDomUtil]::new().jinit_PointsDomUtil_0()
    }

    [void] initFields_PointsDomUtil() {
        $this.LINES = 'lines'
        $this.POINTONE = 'pointOne'
        $this.POINTTWO = 'pointTwo'
        $this.ROTATEDPOINTONE = 'rotatedPointOne'
        $this.ROTATEDPOINTTWO = 'rotatedPointTwo'
        $this.LINE = 'line'
    }

    [object] jinit_PointsDomUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_PointsDomUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [PointsDomUtil]::instance
        return $null
    }
    [object] toDom_2($canvasDom, $pointVector) {
        $tempPointVector = [PointsUtil]::getInstance_0().doTransforms_3($pointVector, $canvasDom.getAngle_0(), [PointFactory]::getInstance_0().createXY_2($canvasDom.getDimension_0().getWidth_0(), $canvasDom.getDimension_0().getHeight_0()))
        $document = [WorkAreaJPanel]::getDocument_0()
        $linesNode = $document.createElement_1($this.LINES)
        $size2 = $tempPointVector.size_0()
        $size = $pointVector.size_0()
        $firstPoint = $null
        $rotatedFirstPoint = $null
        $index = 0
        if ((($index -lt $size) -and ($index -lt $size2))) {
            $rotatedFirstPoint = $tempPointVector.get_1($index)
            $firstPoint = $pointVector.get_1($index)
            $index++
        }
        while ((($index -lt $size) -and ($index -lt $size2))) {
            $lineNode = $document.createElement_1($this.LINE)
            $rotatedSecondPoint = $tempPointVector.get_1($index)
            $secondPoint = $pointVector.get_1($index)
            $pointOneNode = $this.getPointNode_2($firstPoint, $this.POINTONE)
            $pointTwoNode = $this.getPointNode_2($secondPoint, $this.POINTTWO)
            $rotatedPointOneNode = $this.getPointNode_2($rotatedFirstPoint, $this.ROTATEDPOINTONE)
            $rotatedPointTwoNode = $this.getPointNode_2($rotatedSecondPoint, $this.ROTATEDPOINTTWO)
            $lineNode.appendChild_1($pointOneNode)
            $lineNode.appendChild_1($pointTwoNode)
            $lineNode.appendChild_1($rotatedPointOneNode)
            $lineNode.appendChild_1($rotatedPointTwoNode)
            $firstPoint = $secondPoint
            $rotatedFirstPoint = $rotatedSecondPoint
            $linesNode.appendChild_1($lineNode)
            $index++
        }
        return $linesNode
        return $null
    }
    [object] getPointNode_2($point, $pointName) {
        $document = [WorkAreaJPanel]::getDocument_0()
        $pointNode = $document.createElement_1($pointName)
        $xNode = $document.createElement_1([PositionStrings]::getInstance_0().X)
        $xTextNode = $document.createTextNode_1([JInteger]::toString_1($point.getX_0()))
        $xNode.appendChild_1($xTextNode)
        $yNode = $document.createElement_1([PositionStrings]::getInstance_0().Y)
        $yTextNode = $document.createTextNode_1([JInteger]::toString_1($point.getY_0()))
        $yNode.appendChild_1($yTextNode)
        $pointNode.appendChild_1($xNode)
        $pointNode.appendChild_1($yNode)
        return $pointNode
        return $null
    }
}


