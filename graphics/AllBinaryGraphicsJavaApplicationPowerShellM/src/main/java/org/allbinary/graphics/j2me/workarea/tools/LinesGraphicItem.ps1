# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.workarea.tools

class LinesGraphicItem : JObject {
    static [string] $jinterfaces = ' GraphicItemInterface '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $gameInputStrings = $null
    [object] $treeNode = $null
    [object] $pointTreeNodeVector = $null
    [object] $currentMousePoint = $null
    [object] $fulcrumPoint = $null
    [object] $active = $false
    [object] $theta = 0.0
    [object] $color = $null
    [object] $points = $null
    static [object] $RECT = 'rect'
    static [object] $ARC = 'arc'
    static [object] $STRING = 'string'
    static [object] $CHAR = 'char'
    static [object] $IMAGE = 'image'
    static [object] $item = 0
    static [object] $NAME = 'Line Tool'

    [void] initFields_LinesGraphicItem() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.gameInputStrings = [GameInputStrings]::getInstance_0()
        $this.active = $false
        $this.theta = 0.0
        $this.color = [Color]::new().jinit_Color_1([BasicColorFactory]::getInstance_0().WHITE.intValue_0())
    }
    [object] jinit_LinesGraphicItem_0() {
        $this.jinit_JObject_0()
        $this.initFields_LinesGraphicItem()
        $this.points = [Points]::new().jinit_Points_0()
        try {
            $this.init_0()
            $this.active = $true
        } catch {
            $jcaughtN77273 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN77273, [Exception])) {
                $e = $jcaughtN77273
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.CONSTRUCTOR, $e)
            } else {
                throw $jcaughtN77273
            }
        }
        return $this
    }
    [object] jinit_LinesGraphicItem_1($linesNode) {
        $this.jinit_JObject_0()
        $this.initFields_LinesGraphicItem()
        $this.points = [Points]::new().jinit_Points_0()
        $this.init_0()
        $this.active = $false
        $lineNodes = [DomHelper]::getInstance_0().getWithoutTextNodes_1($linesNode.getChildNodes_0())
        $numberOfLines = $lineNodes.size_0()
        $index = 0
        for (; ($index -lt $numberOfLines); $index++) {
            $lineNode = $lineNodes.get_1($index)
            $pointNodes = [DomHelper]::getInstance_0().getWithoutTextNodes_1($lineNode.getChildNodes_0())
            $pointOneNode = [DomHelper]::getInstance_0().searchNodeList_2([PointsDomUtil]::getInstance_0().POINTONE, $pointNodes)
            $this.addPoint_1($pointOneNode.getChildNodes_0())
            if (($index -eq [JR]::i32($numberOfLines - 1))) {
                $pointTwoNode = [DomHelper]::getInstance_0().searchNodeList_2([PointsDomUtil]::getInstance_0().POINTTWO, $pointNodes)
                $this.addPoint_1($pointTwoNode.getChildNodes_0())
            }
        }
        if (($numberOfLines -eq 0)) {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Lines node does not contain a line'))
        }
        return $this
    }
    [void] init_0() {
        $this.treeNode = [DefaultMutableTreeNode]::new().jinit_DefaultMutableTreeNode_1(([PointsDomUtil]::getInstance_0().LINES + [JR]::str([LinesGraphicItem]::item)))
        [LinesGraphicItem]::item++
        $this.points.init_0()
        $this.pointTreeNodeVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.fulcrumPoint = [PointFactory]::getInstance_0().createXY_2(0, 0)
    }
    [void] translate_2($x, $y) {
        [StatusFactory]::getInstance_0().setStatus_1(('Translating: ' + [JR]::str($this.points.getPoints_0())))
        $basicGraphicsPipeline = [BasicGraphicsPipeline]::new().jinit_BasicGraphicsPipeline_1($this.points.getPoints_0())
        $basicGraphicsPipeline.translate_2($x, $y)
        $this.points = [Points]::new().jinit_Points_0()
        $this.points.addPoints_1($basicGraphicsPipeline.getMatrix_0())
    }
    [void] setRotate_1($theta_l) {
        while (($theta_l -gt (2.0 * [JMath]::PI))) {
            $theta_l = ($theta_l - (2.0 * [JMath]::PI))
        }
        while (($theta_l -lt 0.0)) {
            $theta_l = ($theta_l + (2.0 * [JMath]::PI))
        }
        $this.theta = $theta_l
    }
    [void] addRotate_1($theta_l) {
        $this.setRotate_1(($this.theta + $theta_l))
    }
    [void] setAngle_1($angle) {
        $this.setRotate_1([JMath]::toRadians_1($angle))
    }
    [void] addAngle_1($angle) {
        $this.setRotate_1(($this.theta + [JMath]::toRadians_1($angle)))
    }
    [object] getTreeNode_0() {
        return $this.treeNode
        return $null
    }
    [object] getName_0() {
        return [LinesGraphicItem]::NAME
        return $null
    }
    static [object] getStaticName_0() {
        return [LinesGraphicItem]::NAME
        return $null
    }
    [void] addPoint_1([object]$pointNodes) {
        $list = [DomHelper]::getInstance_0().getWithoutTextNodes_1($pointNodes)
        $xNode = [DomHelper]::getInstance_0().searchNodeList_2([PositionStrings]::getInstance_0().X, $list)
        $xTextNode = $xNode.getFirstChild_0()
        $xInteger = $xTextNode.getNodeValue_0()
        $yNode = [DomHelper]::getInstance_0().searchNodeList_2([PositionStrings]::getInstance_0().Y, $list)
        $yTextNode = $yNode.getFirstChild_0()
        $yInteger = $yTextNode.getNodeValue_0()
        $point = [PointFactory]::getInstance_0().createXY_2($xInteger.intValue_0(), $yInteger.intValue_0())
        $this.addPoint_1($point)
    }
    [void] addPoint_1([object]$point) {
        $this.points.getPoints_0().add_1($point)
        $this.logUtil.putF_3($point.toString_0(), $this, 'addPoint')
        $this.pointTreeNodeVector.add_1([DefaultMutableTreeNode]::new().jinit_DefaultMutableTreeNode_1($point.toString_0()))
        $this.treeNode.add_1($this.pointTreeNodeVector.get_1([JR]::i32($this.pointTreeNodeVector.size_0() - 1)))
    }
    [object] removePoint_0() {
        $point = $null
        if (($this.points.getSize_0() -gt 0)) {
            $lastPoint = [JR]::i32($this.points.getSize_0() - 1)
            $point = $this.points.getPoints_0().removeAt_1($lastPoint)
            $index = [JR]::i32($this.pointTreeNodeVector.size_0() - 1)
            if (($index -gt 0)) {
                $this.treeNode.remove_1($this.pointTreeNodeVector.get_1($index))
                $this.pointTreeNodeVector.remove_1($index)
            }
        }
        return $point
        return $null
    }
    [object] isActive_0() {
        return $this.active
        return $null
    }
    [void] deactivate_0() {
        $this.active = $false
    }
    [void] activate_0() {
        $this.active = $true
    }
    [void] duplicatePoints_1($list) {
        $size = $list.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $point = $list.get_1($index)
            if ((-not [JR]::isNull($point))) {
                $this.points.getPoints_0().add_1([PointFactory]::getInstance_0().createXY_2($point.getX_0(), $point.getY_0()))
                $this.pointTreeNodeVector.add_1([DefaultMutableTreeNode]::new().jinit_DefaultMutableTreeNode_1($point.toString_0()))
                $this.treeNode.add_1($this.pointTreeNodeVector.get_1([JR]::i32($this.pointTreeNodeVector.size_0() - 1)))
            }
        }
    }
    [object] duplicate_0() {
        $linesGraphicItem = [LinesGraphicItem]::new().jinit_LinesGraphicItem_0()
        $linesGraphicItem.duplicatePoints_1($this.points.getPoints_0())
        $linesGraphicItem.deactivate_0()
        return $linesGraphicItem
        return $null
    }
    [object] getAngle_0() {
        return [JMath]::toDegrees_1($this.theta)
        return $null
    }
    [void] setFulcrumPoint_1($point) {
        $this.fulcrumPoint = $point
    }
    [void] paint_5($g, $canvasAngle, $dimension, $x, $y) {
        try {
            $graphics = $g
            $graphics.setColor_1($this.getColor_0())
            $graphics.setStroke_1([BasicStroke]::new().jinit_BasicStroke_1($x))
            if (($this.isActive_0() -and (-not [JR]::isNull($this.currentMousePoint)))) {
                $this.points.getPoints_0().add_1($this.currentMousePoint)
            }
            $tempPointVector = [PointsUtil]::getInstance_0().doTransforms_3($this.points.getPoints_0(), $canvasAngle, [PointFactory]::getInstance_0().createXY_2($dimension.getWidth_0(), $dimension.getHeight_0()))
            if (($this.isActive_0() -and (-not [JR]::isNull($this.currentMousePoint)))) {
                $this.currentMousePoint = $this.points.getPoints_0().removeAt_1([JR]::i32($this.points.getSize_0() - 1))
            }
            $size = $tempPointVector.size_0()
            $firstPoint = $null
            if (($size -gt 0)) {
                $firstPoint = $tempPointVector.get_1(0)
            }
            $index = 1
            for (; ($index -lt $size); $index++) {
                $secondPoint = $tempPointVector.get_1($index)
                $graphics.drawLine_4([JR]::i32(([JR]::imul($firstPoint.getX_0(), $x)) - ([JR]::idiv($x, 4))), [JR]::i32(([JR]::imul($firstPoint.getY_0(), $y)) - ([JR]::idiv($y, 4))), [JR]::i32(([JR]::imul($secondPoint.getX_0(), $x)) - ([JR]::idiv($x, 4))), [JR]::i32(([JR]::imul($secondPoint.getY_0(), $y)) - ([JR]::idiv($y, 4))))
                $firstPoint = $secondPoint
            }
        } catch {
            $jcaughtN81717 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN81717, [Exception])) {
                $e = $jcaughtN81717
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'mouseMoved', $e)
            } else {
                throw $jcaughtN81717
            }
        }
    }
    [object] toDom_1($canvasDom) {
        return [PointsDomUtil]::getInstance_0().toDom_2($canvasDom, $this.points.getPoints_0())
        return $null
    }
    [object] isValid_0() {
        return $this.points.isValid_0()
        return $null
    }
    [object] getPointsInterface_0() {
        return $this.points
        return $null
    }
    [void] setPointsInterface_1($points_l) {
        $this.points = $points_l
    }
    [object] getColor_0() {
        return $this.color
        return $null
    }
    [void] setColor_1($color_l) {
        $this.color = $color_l
    }
    [void] mouseClicked_3($mouseEvent, $x, $y) {
        try {
            $mousePoint = [PointFactory]::getInstance_0().createXY_2($mouseEvent.getPoint_0().x, $mouseEvent.getPoint_0().y)
            if (([JR]::eq((($mouseEvent.getModifiers_0() -band $mouseEvent.BUTTON1_MASK)), $mouseEvent.BUTTON1_MASK))) {
                $point = [PointFactory]::getInstance_0().createXY_2([JR]::idiv($mousePoint.getX_0(), $x), [JR]::idiv($mousePoint.getY_0(), $y))
                [StatusFactory]::getInstance_0().setStatus_1(('Line Point Added: ' + $point.toString_0()))
                $this.addPoint_1($point)
            } elseif (([JR]::eq((($mouseEvent.getModifiers_0() -band $mouseEvent.BUTTON3_MASK)), $mouseEvent.BUTTON3_MASK))) {
                [StatusFactory]::getInstance_0().setStatus_1('Line Point Removed')
                $this.removePoint_0()
            }
            $this.currentMousePoint = $mousePoint
        } catch {
            $jcaughtN83392 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN83392, [Exception])) {
                $e = $jcaughtN83392
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'mouseMoved', $e)
            } else {
                throw $jcaughtN83392
            }
        }
    }
    [void] mouseEntered_1($mouseEvent) {
    }
    [void] mouseExited_1($mouseEvent) {
    }
    [void] mousePressed_3($mouseEvent, $xPixelsPerCell, $yPixelsPerCell) {
    }
    [void] mouseReleased_3($mouseEvent, $xPixelsPerCell, $yPixelsPerCell) {
    }
    [void] mouseDragged_3($mouseEvent, $xPixelsPerCell, $yPixelsPerCell) {
    }
    [void] mouseMoved_3($mouseEvent, $x, $y) {
        try {
            $mousePoint = [PointFactory]::getInstance_0().createXY_2($mouseEvent.getPoint_0().x, $mouseEvent.getPoint_0().y)
            $point = [PointFactory]::getInstance_0().createXY_2([JR]::idiv($mousePoint.getX_0(), $x), [JR]::idiv($mousePoint.getY_0(), $y))
            $this.currentMousePoint = $point
        } catch {
            $jcaughtN84372 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN84372, [Exception])) {
                $e = $jcaughtN84372
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'mouseMoved', $e)
            } else {
                throw $jcaughtN84372
            }
        }
    }
    [void] keyPressed_1($keyEvent) {
        try {
            $keyCode = $keyEvent.getKeyCode_0()
            if (([JR]::eq($keyCode, $keyEvent.VK_ESCAPE))) {
                [StatusFactory]::getInstance_0().setStatus_1('Deactivated')
                $this.deactivate_0()
            } elseif (([JR]::eq($keyCode, $keyEvent.VK_UP))) {
                $this.translate_2(0, [JR]::i32(-1))
            } elseif (([JR]::eq($keyCode, $keyEvent.VK_DOWN))) {
                $this.translate_2(0, 1)
            } elseif (([JR]::eq($keyCode, $keyEvent.VK_LEFT))) {
                $this.translate_2([JR]::i32(-1), 0)
            } elseif (([JR]::eq($keyCode, $keyEvent.VK_RIGHT))) {
                $this.translate_2(1, 0)
            }
        } catch {
            $jcaughtN84787 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN84787, [Exception])) {
                $e = $jcaughtN84787
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.gameInputStrings.KEY_PRESSED, $e)
            } else {
                throw $jcaughtN84787
            }
        }
    }
    [void] keyReleased_1($keyEvent) {
    }
    [void] keyTyped_1($keyEvent) {
    }
}


