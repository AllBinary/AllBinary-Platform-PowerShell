# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.workarea.canvas

class CanvasDom : JObject {
    [object] $graphicsStrings = $null
    [object] $graphicItemHashMap = $null
    [object] $angle = 0.0
    [object] $dimension = $null
    [object] $grid_0 = $null
    static [object] $FRAME = 'frame'
    static [object] $ROTATE = 'rotate'
    static [object] $SIZE = 'size'
    static [object] $X = 'X'
    static [object] $Y = 'Y'
    static [object] $ZOOM = 'zoom'
    static [object] $GRID_4 = 'grid'
    static [object] $ENABLED = 'enabled'
    static [object] $POSSIBLE = 'possible'
    static [object] $GRAPHICITEMS = 'graphicItems'
    static [object] $REAL_SIZE = 'realSize'

    [void] initFields_CanvasDom() {
        $this.graphicsStrings = [GraphicsStrings]::getInstance_0()
    }
    [object] jinit_CanvasDom_1([object]$canvasNode) {
        $this.jinit_JObject_0()
        $this.initFields_CanvasDom()
        $this.grid_0 = [Grid]::new().jinit_Grid_0()
        $this.grid_0.grid = [PointFactory]::getInstance_0().createXY_2(0, 0)
        $this.dimension = [IntegerDimension]::new().jinit_IntegerDimension_2(0, 0)
        $name = $canvasNode.getNodeName_0()
        if (($name.compareTo_1([CanvasDom]::FRAME) -eq 0)) {
            $this.graphicItemHashMap = [StdUtil]::getInstance_0().createHashMap_0()
            $angleNode = [DomHelper]::getInstance_0().searchNodeList_2([CanvasDom]::ROTATE, $canvasNode.getChildNodes_0())
            $angleTextNode = $angleNode.getFirstChild_0()
            $angle_l = $angleTextNode.getNodeValue_0().doubleValue_0()
            $this.setAngle_1($angle_l)
            $sizeNode = [DomHelper]::getInstance_0().searchNodeList_2([CanvasDom]::SIZE, $canvasNode.getChildNodes_0())
            $xNode = [DomHelper]::getInstance_0().searchNodeList_2([CanvasDom]::X, $sizeNode.getChildNodes_0())
            $xTextNode = $xNode.getFirstChild_0()
            $x_l = $xTextNode.getNodeValue_0().intValue_0()
            $yNode = [DomHelper]::getInstance_0().searchNodeList_2([CanvasDom]::Y, $sizeNode.getChildNodes_0())
            $yTextNode = $yNode.getFirstChild_0()
            $y_l = $yTextNode.getNodeValue_0().intValue_0()
            $this.setWorkArea_2($x_l, $y_l)
            $zoomNode = [DomHelper]::getInstance_0().searchNodeList_2([CanvasDom]::ZOOM, $canvasNode.getChildNodes_0())
            $zoomTextNode = $zoomNode.getFirstChild_0()
            $this.grid_0.setZoom_1($zoomTextNode.getNodeValue_0().intValue_0())
            $gridNode = [DomHelper]::getInstance_0().searchNodeList_2([CanvasDom]::GRID_4, $canvasNode.getChildNodes_0())
            $gridSizeNode = [DomHelper]::getInstance_0().searchNodeList_2([CanvasDom]::SIZE, $gridNode.getChildNodes_0())
            $gridXNode = [DomHelper]::getInstance_0().searchNodeList_2([CanvasDom]::X, $gridSizeNode.getChildNodes_0())
            $gridXTextNode = $gridXNode.getFirstChild_0()
            $gridX = $gridXTextNode.getNodeValue_0().intValue_0()
            $gridYNode = [DomHelper]::getInstance_0().searchNodeList_2([CanvasDom]::Y, $gridSizeNode.getChildNodes_0())
            $gridYTextNode = $gridYNode.getFirstChild_0()
            $gridY = $gridYTextNode.getNodeValue_0().intValue_0()
            $this.setGrid_2($gridX, $gridY)
            $enableNode = [DomHelper]::getInstance_0().searchNodeList_2([CanvasDom]::ENABLED, $gridNode.getChildNodes_0())
            $enableTextNode = $enableNode.getFirstChild_0()
            $this.grid_0.showGrid_1($enableTextNode.getNodeValue_0().booleanValue_0())
            $possibleNode = [DomHelper]::getInstance_0().searchNodeList_2([CanvasDom]::POSSIBLE, $gridNode.getChildNodes_0())
            $possibleTextNode = $possibleNode.getFirstChild_0()
            $this.grid_0.isGridPossible = $possibleTextNode.getNodeValue_0().booleanValue_0()
            $graphicItemNodeList = [DomHelper]::getInstance_0().getChildrenWithoutTextNodes_2([CanvasDom]::GRAPHICITEMS, $canvasNode.getChildNodes_0())
            if ((-not [JR]::isNull($graphicItemNodeList))) {
                $this.graphicItemHashMap = [GraphicItemFactory]::getInstance_0().getInstance_1($graphicItemNodeList)
            }
        } else {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1(('Frame Element Not Found but Found: ' + $name)))
        }
        return $this
    }
    [object] jinit_CanvasDom_1([object]$canvasJPanel) {
        $this.jinit_JObject_0()
        $this.initFields_CanvasDom()
        $this.angle = $canvasJPanel.getAngle_0()
        $this.graphicItemHashMap = $canvasJPanel.getGraphicItemHashMap_0()
        $this.dimension = $canvasJPanel.getCanvasDimension_0()
        $this.grid_0 = [Grid]::new().jinit_Grid_1($canvasJPanel.getGrid_0())
        $this.angle = $canvasJPanel.getAngle_0()
        return $this
    }
    [object] getAngle_0() {
        return $this.angle
        return $null
    }
    [object] getGraphicItemHashMap_0() {
        return $this.graphicItemHashMap
        return $null
    }
    [void] setAngle_1($angle_l) {
        $this.angle = $angle_l
    }
    [void] setWorkArea_2($x_l, $y_l) {
        $this.setDimension_1([IntegerDimension]::new().jinit_IntegerDimension_2($x_l, $y_l))
    }
    [void] setGrid_2($gridX, $gridY) {
        $this.grid_0.grid = [PointFactory]::getInstance_0().createXY_2($gridX, $gridY)
    }
    [object] getPointNode_2($point, $pointName) {
        $document = [WorkAreaJPanel]::getDocument_0()
        $pointNode = $document.createElement_1($pointName)
        $xNode = $document.createElement_1([CanvasDom]::X)
        $xTextNode = $document.createTextNode_1([JInteger]::toString_1($point.getX_0()))
        $xNode.appendChild_1($xTextNode)
        $yNode = $document.createElement_1([CanvasDom]::Y)
        $yTextNode = $document.createTextNode_1([JInteger]::toString_1($point.getY_0()))
        $yNode.appendChild_1($yTextNode)
        $pointNode.appendChild_1($xNode)
        $pointNode.appendChild_1($yNode)
        return $pointNode
        return $null
    }
    [object] toDom_0() {
        $document = [WorkAreaJPanel]::getDocument_0()
        $frameNode = $document.createElement_1([CanvasDom]::FRAME)
        $angleNode = $document.createElement_1([CanvasDom]::ROTATE)
        $angleTextNode = $document.createTextNode_1($this.getAngle_0().toString_0())
        $angleNode.appendChild_1($angleTextNode)
        $sizeNode = $this.getPointNode_2([PointFactory]::getInstance_0().createXY_2($this.getDimension_0().getWidth_0(), $this.getDimension_0().getHeight_0()), [CanvasDom]::SIZE)
        $zoomNode = $document.createElement_1([CanvasDom]::ZOOM)
        $zoomTextNode = $document.createTextNode_1($this.getGrid_0().getZoom_0().toString_0())
        $zoomNode.appendChild_1($zoomTextNode)
        $gridNode = $document.createElement_1([CanvasDom]::GRID_4)
        $gridSizeNode = $this.getPointNode_2($this.getGrid_0().grid, [CanvasDom]::SIZE)
        $gridNode.appendChild_1($gridSizeNode)
        $enableNode = $document.createElement_1([CanvasDom]::ENABLED)
        $enableTextNode = $document.createTextNode_1($this.getGrid_0().isGridOn_0().toString_0())
        $enableNode.appendChild_1($enableTextNode)
        $gridNode.appendChild_1($enableNode)
        $possibleNode = $document.createElement_1([CanvasDom]::POSSIBLE)
        $possibleTextNode = $document.createTextNode_1($this.getGrid_0().isGridPossible_0().toString_0())
        $possibleNode.appendChild_1($possibleTextNode)
        $gridNode.appendChild_1($possibleNode)
        $realSizeNode = $document.createElement_1([CanvasDom]::REAL_SIZE)
        $vectorCenterGenerator = [VectorCenterGenerator]::new().jinit_VectorCenterGenerator_0()
        $vectorCenterGenerator.calculate_1($this.getGraphicItemHashMap_0())
        $widthNode = $document.createElement_1($this.graphicsStrings.WIDTH)
        $widthTextNode = $document.createTextNode_1([JInteger]::toString_1($vectorCenterGenerator.getWidth_0()))
        $widthNode.appendChild_1($widthTextNode)
        $realSizeNode.appendChild_1($widthNode)
        $heightNode = $document.createElement_1($this.graphicsStrings.HEIGHT)
        $heightTextNode = $document.createTextNode_1([JInteger]::toString_1($vectorCenterGenerator.getHeight_0()))
        $heightNode.appendChild_1($heightTextNode)
        $realSizeNode.appendChild_1($heightNode)
        $frameNode.appendChild_1($angleNode)
        $frameNode.appendChild_1($sizeNode)
        $frameNode.appendChild_1($zoomNode)
        $frameNode.appendChild_1($gridNode)
        $frameNode.appendChild_1($realSizeNode)
        $graphicItemNode = $document.createElement_1([CanvasDom]::GRAPHICITEMS)
        $graphicItemArray = $this.getGraphicItemHashMap_0().keySet_0().toArray_0()
        $size_l = $graphicItemArray.Length
        $index = 0
        for (; ($index -lt $size_l); $index++) {
            $item = $this.graphicItemHashMap.get_1($graphicItemArray[$index])
            if (([JR]::eq($item.getName_0(), [LinesGraphicItem]::getStaticName_0()))) {
                if ($item.isValid_0()) {
                    $graphicItemNode.appendChild_1($item.toDom_1($this))
                }
            }
        }
        $frameNode.appendChild_1($graphicItemNode)
        return $frameNode
        return $null
    }
    [object] getDimension_0() {
        return $this.dimension
        return $null
    }
    [void] setDimension_1($dimension_l) {
        $this.dimension = $dimension_l
    }
    [object] getGrid_0() {
        return $this.grid_0
        return $null
    }
}


