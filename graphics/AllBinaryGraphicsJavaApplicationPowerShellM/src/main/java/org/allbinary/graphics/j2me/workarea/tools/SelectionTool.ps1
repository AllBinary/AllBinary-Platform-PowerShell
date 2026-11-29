# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.workarea.tools

class SelectionTool : JObject {
    static [string] $jinterfaces = ' GraphicItemInterface '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $canvasJPanel = $null
    [object] $active = $false
    [object] $controlIdDown = $false
    [object] $rectColor = $null
    [object] $startPoint = $null
    [object] $endPoint = $null
    static [object] $NAME = 'Selection Tool'

    [void] initFields_SelectionTool() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.active = $true
        $this.rectColor = [Color]::new().jinit_Color_1([BasicColorFactory]::getInstance_0().RED.intValue_0())
        $this.startPoint = [PointFactory]::getInstance_0().ZERO_ZERO
        $this.endPoint = $this.startPoint
    }
    [object] jinit_SelectionTool_1($canvasJPanel_l) {
        $this.jinit_JObject_0()
        $this.initFields_SelectionTool()
        $this.canvasJPanel = $canvasJPanel_l
        return $this
    }
    [void] setColor_1($color) {
    }
    [object] getTreeNode_0() {
        return $null
        return $null
    }
    [object] getPointsInterface_0() {
        return $null
        return $null
    }
    [void] setPointsInterface_1($points) {
    }
    [object] isValid_0() {
        return $true
        return $null
    }
    [object] isActive_0() {
        return $this.active
        return $null
    }
    [void] deactivate_0() {
    }
    [void] activate_0() {
    }
    [void] setFulcrumPoint_1($point) {
    }
    [void] translate_2($x, $y) {
    }
    [void] setRotate_1($theta) {
    }
    [void] addRotate_1($theta) {
    }
    [void] setAngle_1($angle) {
    }
    [void] addAngle_1($angle) {
    }
    [object] getAngle_0() {
        return 0.0
        return $null
    }
    [void] makeSelection_0() {
        $xRect = $this.getXRect_0()
        $xRect2 = ([JMath]::abs_1([JR]::i32($this.endPoint.getX_0() - $this.startPoint.getX_0())) + $xRect)
        $yRect = $this.getYRect_0()
        $yRect2 = ([JMath]::abs_1([JR]::i32($this.endPoint.getY_0() - $this.startPoint.getY_0())) + $yRect)
        $hashMap = $this.canvasJPanel.getGraphicItemHashMap_0()
        $graphicItemArray = $hashMap.keySet_0().toArray_0()
        $size = $graphicItemArray.Length
        $index = 0
        for (; ($index -lt $size); $index++) {
            $item = $hashMap.get_1($graphicItemArray[$index])
            if (([JR]::eq($item.getName_0(), [LinesGraphicItem]::getStaticName_0()))) {
                if ([RectangleCollisionPointUtil]::allPointsInsideCell_7($xRect, $yRect, $xRect2, $yRect2, $item.getPointsInterface_0().getPoints_0(), $this.canvasJPanel.getXPixelsPerWorkAreaPixel_0(), $this.canvasJPanel.getYPixelsPerWorkAreaPixel_0())) {
                    $item.setColor_1([Color]::YELLOW)
                    $item.activate_0()
                } elseif ((-not $this.controlIdDown)) {
                    $item.setColor_1([Color]::WHITE)
                    $item.deactivate_0()
                }
            }
        }
    }
    [object] getXRect_0() {
        $xDiff = [JR]::i32($this.endPoint.getX_0() - $this.startPoint.getX_0())
        $xRect = $this.startPoint.getX_0()
        if (($xDiff -lt 0)) {
            $xRect = $this.endPoint.getX_0()
        }
        return $xRect
        return $null
    }
    [object] getYRect_0() {
        $yDiff = [JR]::i32($this.endPoint.getY_0() - $this.startPoint.getY_0())
        $yRect = $this.startPoint.getY_0()
        if (($yDiff -lt 0)) {
            $yRect = $this.endPoint.getY_0()
        }
        return $yRect
        return $null
    }
    [void] paint_5($g, $canvasAngle, $dimension, $x, $y) {
        $g.setColor_1($this.rectColor)
        $xRect = $this.getXRect_0()
        $width = [JMath]::abs_1([JR]::i32($this.endPoint.getX_0() - $this.startPoint.getX_0()))
        $yRect = $this.getYRect_0()
        $height = [JMath]::abs_1([JR]::i32($this.endPoint.getY_0() - $this.startPoint.getY_0()))
        $g.drawRect_4($xRect, $yRect, $width, $height)
    }
    [object] toDom_1($canvasDom) {
        return $null
        return $null
    }
    [object] removePoint_0() {
        return $null
        return $null
    }
    [void] addPoint_1($point) {
    }
    [object] getName_0() {
        return [SelectionTool]::NAME
        return $null
    }
    static [object] getStaticName_0() {
        return [SelectionTool]::NAME
        return $null
    }
    [void] mouseClicked_3($mouseEvent, $xPixelsPerCell, $yPixelsPerCell) {
    }
    [void] mouseMoved_3($mouseEvent, $xPixelsPerCell, $yPixelsPerCell) {
    }
    [void] mouseEntered_1($mouseEvent) {
    }
    [void] mouseExited_1($mouseEvent) {
    }
    [void] mousePressed_3($mouseEvent, $xPixelsPerCell, $yPixelsPerCell) {
        $this.logUtil.putF_3($this.commonStrings.START, $this, [MouseStrings]::getInstance_0().MOUSE_PRESSED)
        $this.startPoint = [PointFactory]::getInstance_0().createXY_2($mouseEvent.getX_0(), $mouseEvent.getY_0())
        $this.endPoint = $this.startPoint
    }
    [void] mouseReleased_3($mouseEvent, $xPixelsPerCell, $yPixelsPerCell) {
        $this.logUtil.putF_3($this.commonStrings.START, $this, [MouseStrings]::getInstance_0().MOUSE_RELEASED)
        $this.endPoint = [PointFactory]::getInstance_0().createXY_2($mouseEvent.getX_0(), $mouseEvent.getY_0())
        $this.active = $false
        $this.makeSelection_0()
    }
    [void] mouseDragged_3($mouseEvent, $xPixelsPerCell, $yPixelsPerCell) {
        $this.endPoint = [PointFactory]::getInstance_0().createXY_2($mouseEvent.getX_0(), $mouseEvent.getY_0())
    }
    [void] keyPressed_1($keyEvent) {
        if (([JR]::eq($keyEvent.getKeyCode_0(), $keyEvent.VK_CONTROL))) {
            $this.controlIdDown = $true
        }
    }
    [void] keyReleased_1($keyEvent) {
        if (([JR]::eq($keyEvent.getKeyCode_0(), $keyEvent.VK_CONTROL))) {
            $this.controlIdDown = $false
        }
    }
    [void] keyTyped_1($keyEvent) {
    }
    [object] duplicate_0() {
        return $null
        return $null
    }
}


