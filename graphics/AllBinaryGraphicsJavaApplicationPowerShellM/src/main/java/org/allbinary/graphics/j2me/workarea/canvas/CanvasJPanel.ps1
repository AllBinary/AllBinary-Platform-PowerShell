# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.workarea.canvas

class CanvasJPanel : JPanel {
    static [string] $jinterfaces = ' MouseListener MouseMotionListener KeyListener MyGraphicItemEventListener '
    [object] $logUtil = $null
    [object] $guiLog = $null
    [object] $gameInputStrings = $null
    [object] $selectedTool = $null
    [object] $graphicItemHashMap = $null
    [object] $canvasDimension = $null
    [object] $angle = 0.0
    [object] $canvasTreeNode = $null
    [object] $frameLabel = $null
    [object] $workAreaJTreeJPanel = $null
    [object] $grid = $null
    static [object] $frame = 0
    static [object] $gridColor = $null
    static [object] $backgroundColor = $null

    static CanvasJPanel() {
        [CanvasJPanel]::gridColor = [Color]::new().jinit_Color_1([BasicColorFactory]::getInstance_0().WHITE.intValue_0())
        [CanvasJPanel]::backgroundColor = [Color]::new().jinit_Color_1([BasicColorFactory]::getInstance_0().CLEAR_COLOR.intValue_0())
    }

    [void] initFields_CanvasJPanel() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.guiLog = [GuiLog]::getInstance_0()
        $this.gameInputStrings = [GameInputStrings]::getInstance_0()
        $this.selectedTool = $null
        $this.angle = 0.0
    }
    [object] jinit_CanvasJPanel_4($workAreaJTreeJPanel_l, $dimension, $x, $y) {
        $this.jinit_JPanel_0()
        $this.initFields_CanvasJPanel()
        $this.grid = [Grid]::new().jinit_Grid_0()
        try {
            $this.workAreaJTreeJPanel = $workAreaJTreeJPanel_l
            $this.initComponents_0()
            $this.initMyComponents_0()
            $this.setSize_1($dimension)
            $this.setCanvasSize_2($x, $y)
        } catch {
            $jcaughtN79474 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN79474, [Exception])) {
                $e = $jcaughtN79474
            if ([LOGGING]::contains_1([LOGGING]::GRAPHICSCREATION)) {
                $this.guiLog.put_4('Constructor Error', $this, 'contructor', $e)
            }
            } else {
                throw $jcaughtN79474
            }
        }
        return $this
    }
    [object] jinit_CanvasJPanel_3($workAreaJTreeJPanel_l, $dimension, $canvasDom) {
        $this.jinit_JPanel_0()
        $this.initFields_CanvasJPanel()
        $this.grid = [Grid]::new().jinit_Grid_1($canvasDom.getGrid_0())
        try {
            $this.workAreaJTreeJPanel = $workAreaJTreeJPanel_l
            $this.initComponents_0()
            $this.initMyComponents_0()
            $this.setSize_1($dimension)
            $this.setCanvasSize_2($canvasDom.getDimension_0().getWidth_0(), $canvasDom.getDimension_0().getHeight_0())
            $this.graphicItemHashMap = $canvasDom.getGraphicItemHashMap_0()
            $graphicItemArray = $this.graphicItemHashMap.keySet_0().toArray_0()
            $size = $graphicItemArray.Length
            $index = 0
            for (; ($index -lt $size); $index++) {
                $graphicItemTreeNode = $graphicItemArray[$index]
                $this.canvasTreeNode.add_1($graphicItemTreeNode)
            }
            $this.repaint_0()
            $this.setAngle_1($canvasDom.getAngle_0())
            $this.workAreaJTreeJPanel.updateTree_0()
            $this.workAreaJTreeJPanel.expand_0()
            $this.workAreaJTreeJPanel.repaint_0()
        } catch {
            $jcaughtN79861 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN79861, [Exception])) {
                $e = $jcaughtN79861
            if ([LOGGING]::contains_1([LOGGING]::GRAPHICSCREATION)) {
                $this.guiLog.put_4('Constructor Error', $this, 'contructor', $e)
            }
            } else {
                throw $jcaughtN79861
            }
        }
        return $this
    }
    [void] initMyComponents_0() {
        $this.frameLabel = [CanvasTreeLabel]::new().jinit_CanvasTreeLabel_1(('FrameLabel' + [CanvasJPanel]::frame.toString_0()))
        $this.canvasTreeNode = [DefaultMutableTreeNode]::new().jinit_DefaultMutableTreeNode_1($this.frameLabel)
        [CanvasJPanel]::frame++
        $this.workAreaJTreeJPanel.add_1($this.getTreeNode_0())
        $this.graphicItemHashMap = [StdUtil]::getInstance_0().createHashMap_0()
        $this.grid.grid = [PointFactory]::getInstance_0().createXY_2(0, 0)
        $this.setCanvasDimension_1([IntegerDimension]::new().jinit_IntegerDimension_2(0, 0))
        $this.selectedTool = $null
        $this.addKeyListener_1($this)
        $this.addMouseListener_1($this)
        $this.addMouseMotionListener_1($this)
        [MyGraphicItemEventService]::addListener_1($this)
    }
    [object] getTreeNode_0() {
        return $this.canvasTreeNode
        return $null
    }
    [void] initComponents_0() {
        $this.setLayout_1([GridLayout]::new().jinit_GridLayout_2(1, 1))
    }
    [void] setCanvasSize_2($x, $y) {
        $this.grid.isGridPossible = $true
        if (($x -le 0)) {
            $this.grid.isGridPossible = $false
            throw [JR]::throwable([GraphicsException]::new().jinit_GraphicsException_3(('X Size Error: ' + [JR]::str($x)), $this, 'setWorkAreaSize'))
        }
        if (($y -le 0)) {
            $this.grid.isGridPossible = $false
            throw [JR]::throwable([GraphicsException]::new().jinit_GraphicsException_3(('Y Size Error: ' + [JR]::str($y)), $this, 'setWorkAreaSize'))
        }
        if (($x -gt $this.getWidth_0())) {
            $this.grid.isGridPossible = $false
        }
        if (($y -gt $this.getHeight_0())) {
            $this.grid.isGridPossible = $false
        }
        $this.setCanvasDimension_1([IntegerDimension]::new().jinit_IntegerDimension_2($x, $y))
        $this.grid.isChanged = $true
    }
    [void] setGrid_1($point) {
        $this.setGrid_2($point.getX_0(), $point.getY_0())
    }
    [void] setGrid_2($xSize, $ySize) {
        try {
            if ((($xSize -ge [JR]::idiv($this.getCanvasDimension_0().getWidth_0(), 2)) -or ($xSize -lt 1))) {
                throw [JR]::throwable([GraphicsException]::new().jinit_GraphicsException_3(((('X Size Error: ' + [JR]::str($xSize)) + ' WorkArea X: ') + [JR]::str($this.getCanvasDimension_0().getWidth_0())), $this, 'setGrid'))
            }
            if ((($ySize -ge [JR]::idiv($this.getCanvasDimension_0().getHeight_0(), 2)) -or ($ySize -lt 1))) {
                throw [JR]::throwable([GraphicsException]::new().jinit_GraphicsException_3(((('Y Size Error' + [JR]::str($ySize)) + ' WorkArea Y: ') + [JR]::str($this.getCanvasDimension_0().getHeight_0())), $this, 'setGrid'))
            }
            $this.grid.grid = [PointFactory]::getInstance_0().createXY_2($xSize, $ySize)
            $this.grid.isChanged = $true
        } catch {
            $jcaughtN81875 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN81875, [Exception])) {
                $e = $jcaughtN81875
            } else {
                throw $jcaughtN81875
            }
        }
    }
    [void] setDefaultGrid_0() {
        $xPixelsPerWorkAreaPixel = [JR]::div($this.getWidth_0(), $this.getCanvasDimension_0().getWidth_0())
        $yPixelsPerWorkAreaPixel = [JR]::div($this.getHeight_0(), $this.getCanvasDimension_0().getHeight_0())
        $this.setGrid_2(1, 1)
        $this.grid.isChanged = $true
    }
    [object] getAngle_0() {
        return $this.angle
        return $null
    }
    [void] setAngle_1($angle_l) {
        $this.angle = $angle_l
    }
    [void] addAngle_1($angle_l) {
        $this.setAngle_1(($this.angle + $angle_l))
    }
    [void] explodeAll_0() {
        $newPoints = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $graphicItemArray = $this.getGraphicItemHashMap_0().keySet_0().toArray_0()
        $size = $graphicItemArray.Length
        $index = 0
        for (; ($index -lt $size); $index++) {
            $graphicItemNode = $graphicItemArray[$index]
            $graphicItem = $this.getGraphicItemHashMap_0().get_1($graphicItemNode)
            if (([JR]::eq($graphicItem.getName_0(), [LinesGraphicItem]::getStaticName_0()))) {
                while (($graphicItem.getPointsInterface_0().getSize_0() -gt 2)) {
                    $newGraphicItem = [GraphicItemFactory]::getInstance_0().getInstance_1($graphicItem.getName_0()).getInstance_1($this)
                    $pointOne = [GPoint]::getInstance_1($graphicItem.removePoint_0())
                    $pointTwo = [GPoint]::getInstance_1($graphicItem.removePoint_0())
                    if (((-not [JR]::isNull($pointOne)) -and (-not [JR]::isNull($pointTwo)))) {
                        $newGraphicItem.addPoint_1($pointOne)
                        $newGraphicItem.addPoint_1($pointTwo)
                    }
                    $newPoints.add_1($newGraphicItem)
                }
            }
        }
        $size2 = $newPoints.size_0()
        $index = 0
        for (; ($index -lt $size2); $index++) {
            $newGraphicItem = $newPoints.get_1($index)
            $this.canvasTreeNode.add_1($newGraphicItem.getTreeNode_0())
            $this.getGraphicItemHashMap_0().put_2($newGraphicItem.getTreeNode_0(), $newGraphicItem)
        }
        $this.workAreaJTreeJPanel.updateTree_0()
        $this.workAreaJTreeJPanel.expand_0()
        $this.workAreaJTreeJPanel.repaint_0()
    }
    [void] explode_2($howMuch, $explosionType) {
        $graphicItemArray = $this.getGraphicItemHashMap_0().keySet_0().toArray_0()
        $size = $graphicItemArray.Length
        $index = 0
        for (; ($index -lt $size); $index++) {
            $item = $this.getGraphicItemHashMap_0().get_1($graphicItemArray[$index])
            $basicArrayList = [VectorExplosionGenerator]::getInstance_0().createList_3($item.getPointsInterface_0().getPoints_0(), $howMuch, [VectorExplosionGenerator]::getInstance_0().RANDOM)
            $newPoints = [Points]::new().jinit_Points_0()
            $newPoints.addPoints_1($basicArrayList)
            $item.setPointsInterface_1($newPoints)
            $angleDelta = [RandomRotationFactory]::getInstance_0().getNextRandomAngle_1($howMuch)
            $item.setAngle_1($angleDelta)
        }
        $this.repaint_0()
    }
    [void] mirror_0() {
        $width = $this.getCanvasDimension_0().getWidth_0()
        $graphicItemArray = $this.getGraphicItemHashMap_0().keySet_0().toArray_0()
        $size = $graphicItemArray.Length
        $index = 0
        for (; ($index -lt $size); $index++) {
            $item = $this.getGraphicItemHashMap_0().get_1($graphicItemArray[$index])
            $basicArrayList = [VectorMirrorGenerator]::getInstance_0().getInstance_2($item.getPointsInterface_0().getPoints_0(), $width)
            $newPoints = [Points]::new().jinit_Points_0()
            $newPoints.addPoints_1($basicArrayList)
            $item.setPointsInterface_1($newPoints)
        }
        $this.repaint_0()
    }
    [void] center_0() {
        [VectorCenterGenerator]::new().jinit_VectorCenterGenerator_0().transform_1($this.getGraphicItemHashMap_0())
        $this.repaint_0()
    }
    [void] setNewTool_0() {
        try {
            [StatusFactory]::getInstance_0().setStatus_1('Tool Selected')
            $this.selectedTool = [ToolFactory]::getInstance_0().getSelectedToolFactory_0().getInstance_1($this)
            $newNode = $this.selectedTool.getTreeNode_0()
            $this.getGraphicItemHashMap_0().put_2($newNode, $this.selectedTool)
            $this.canvasTreeNode.add_1($newNode)
            if (([JR]::isNull($this.getSelectedTool_0()))) {
                throw [JR]::throwable([GraphicsException]::new().jinit_GraphicsException_3('No Tool Selected', $this, 'setSelectedTool'))
            }
        } catch {
            $jcaughtN85242 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN85242, [Exception])) {
                $e = $jcaughtN85242
            } else {
                throw $jcaughtN85242
            }
        }
    }
    [void] duplicateGraphicItem_1($graphicItem) {
        $graphicItemClone = $graphicItem.duplicate_0()
        $this.getGraphicItemHashMap_0().put_2($graphicItemClone.getTreeNode_0(), $graphicItemClone)
        $this.canvasTreeNode.add_1($graphicItemClone.getTreeNode_0())
    }
    [void] duplicateGraphicItemHashMap_1($hashMap) {
        $mutableTreeNodeArray = $hashMap.keySet_0().toArray_0()
        $size = $mutableTreeNodeArray.Length
        $index = 0
        for (; ($index -lt $size); $index++) {
            $treeNode = $mutableTreeNodeArray[$index]
            $graphicItem = $hashMap.get_1($treeNode)
            $this.duplicateGraphicItem_1($graphicItem)
        }
    }
    [object] getGraphicItemHashMap_0() {
        return $this.graphicItemHashMap
        return $null
    }
    [object] getXPixelsPerWorkAreaPixel_0() {
        $x = [JR]::div(($this.getGrid_0().grid.getX_0() * (($this.getWidth_0() - 10))), $this.getCanvasDimension_0().getWidth_0())
        if (($this.getGrid_0().getZoom_0() -eq 1)) {
            return 1
        } else {
            return $x
        }
        return $null
    }
    [object] getYPixelsPerWorkAreaPixel_0() {
        $y = [JR]::div(($this.getGrid_0().grid.getY_0() * (($this.getHeight_0() - 10))), $this.getCanvasDimension_0().getHeight_0())
        if (($this.getGrid_0().getZoom_0() -eq 1)) {
            return 1
        } else {
            return $y
        }
        return $null
    }
    [object] getSelectedTool_0() {
        return $this.selectedTool
        return $null
    }
    [void] drawItems_1($graphics) {
        $angleDouble = $this.angle
        $graphicItemArray = $this.getGraphicItemHashMap_0().keySet_0().toArray_0()
        $size = $graphicItemArray.Length
        $index = 0
        for (; ($index -lt $size); $index++) {
            $item = $this.getGraphicItemHashMap_0().get_1($graphicItemArray[$index])
            $item.paint_5($graphics, $angleDouble, $this.getCanvasDimension_0(), $this.getXPixelsPerWorkAreaPixel_0(), $this.getYPixelsPerWorkAreaPixel_0())
        }
    }
    [void] drawGrid_1($graphics) {
        $xAdjust = [JR]::div((($this.getWidth_0() % $this.getXPixelsPerWorkAreaPixel_0())), 2)
        $yAdjust = [JR]::div((($this.getHeight_0() % $this.getYPixelsPerWorkAreaPixel_0())), 2)
        $xLeft = $xAdjust
        $yUpper = $yAdjust
        $xRight = ($this.getWidth_0() - $xAdjust)
        $yLower = ($this.getHeight_0() - $yAdjust)
        $graphics.setColor_1([CanvasJPanel]::gridColor)
        $value = $yAdjust
        for (; ($value -le ($this.getHeight_0() - $yAdjust)); $value = [JR]::i32($value + $this.getYPixelsPerWorkAreaPixel_0())) {
            $graphics.drawLine_4($xLeft, $value, $xRight, $value)
        }
        $value = $xAdjust
        for (; ($value -le ($this.getWidth_0() - $xAdjust)); $value = [JR]::i32($value + $this.getYPixelsPerWorkAreaPixel_0())) {
            $graphics.drawLine_4($value, $yUpper, $value, $yLower)
        }
    }
    [void] paint_1($graphics) {
        try {
            if ($this.getGrid_0().isChanged) {
                $graphics.setColor_1([CanvasJPanel]::backgroundColor)
                $graphics.fillRect_4(0, 0, $this.getWidth_0(), $this.getHeight_0())
                if (((($this.getGrid_0().getZoom_0() -gt 2) -and $this.getGrid_0().isGridOn) -and $this.getGrid_0().isGridPossible)) {
                    $this.setDefaultGrid_0()
                    $this.drawGrid_1($graphics)
                }
                $this.drawItems_1($graphics)
                $graphics.drawString_3($this.getAngle_0().toString_0(), ($this.getWidth_0() - 75), ($this.getHeight_0() - 15))
                $this.grid.isChanged = $false
            }
        } catch {
            $jcaughtN87791 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN87791, [Exception])) {
                $e = $jcaughtN87791
            } else {
                throw $jcaughtN87791
            }
        }
    }
    [void] repaint_0() {
        if ((-not [JR]::isNull($this.grid))) {
            $this.grid.isChanged = $true
        }
        ([JPanel]$this).repaint_0()
    }
    [object] toDom_0() {
        return [CanvasDom]::new().jinit_CanvasDom_1($this).toDom_0()
        return $null
    }
    [void] changed_0() {
        $this.grid.isChanged = $true
    }
    [void] mouseClicked_1($mouseEvent) {
        [StatusFactory]::getInstance_0().setStatusNoLog_1(([MouseStrings]::getInstance_0().MOUSE_CLICKED_LABEL + [JR]::str($this.logMouseEvent_1($mouseEvent))))
        if (((-not [JR]::isNull($this.getSelectedTool_0())) -and $this.getSelectedTool_0().isActive_0())) {
            $graphicItem = $this.getSelectedTool_0()
            $graphicItem.mouseClicked_3($mouseEvent, $this.getXPixelsPerWorkAreaPixel_0(), $this.getYPixelsPerWorkAreaPixel_0())
        } else {
            $this.setNewTool_0()
            $graphicItem = $this.getSelectedTool_0()
            if ((-not [JR]::isNull($graphicItem))) {
                $graphicItem.mouseClicked_3($mouseEvent, $this.getXPixelsPerWorkAreaPixel_0(), $this.getYPixelsPerWorkAreaPixel_0())
            }
        }
        $this.grid.isChanged = $true
        $this.repaint_0()
        $this.workAreaJTreeJPanel.updateTree_0()
        $this.workAreaJTreeJPanel.expand_0()
        $this.workAreaJTreeJPanel.repaint_0()
    }
    [void] mouseEntered_1($mouseEvent) {
        [StatusFactory]::getInstance_0().setStatusNoLog_1($this.logMouseEvent_1($mouseEvent))
    }
    [void] mouseExited_1($mouseEvent) {
        [StatusFactory]::getInstance_0().setStatusNoLog_1($this.logMouseEvent_1($mouseEvent))
    }
    [void] mousePressed_1($mouseEvent) {
        [StatusFactory]::getInstance_0().setStatusNoLog_1(([MouseStrings]::getInstance_0().MOUSE_PRESSED_LABEL + [JR]::str($this.logMouseEvent_1($mouseEvent))))
        if ((-not [JR]::isNull($this.getSelectedTool_0()))) {
            $graphicItem = $this.getSelectedTool_0()
            $graphicItem.mousePressed_3($mouseEvent, $this.getXPixelsPerWorkAreaPixel_0(), $this.getYPixelsPerWorkAreaPixel_0())
        }
        $this.requestFocus_0()
        $this.grid.isChanged = $true
        $this.repaint_0()
    }
    [void] mouseReleased_1($mouseEvent) {
        [StatusFactory]::getInstance_0().setStatusNoLog_1(([MouseStrings]::getInstance_0().MOUSE_RELEASED_LABEL + [JR]::str($this.logMouseEvent_1($mouseEvent))))
        $graphicItem = $this.getSelectedTool_0()
        if ((-not [JR]::isNull($graphicItem))) {
            $graphicItem.mouseReleased_3($mouseEvent, $this.getXPixelsPerWorkAreaPixel_0(), $this.getYPixelsPerWorkAreaPixel_0())
        }
        $this.requestFocus_0()
        $this.grid.isChanged = $true
        $this.repaint_0()
    }
    [void] mouseDragged_1($mouseEvent) {
        [StatusFactory]::getInstance_0().setStatusNoLog_1(([MouseStrings]::getInstance_0().MOUSE_DRAGGED_LABEL + [JR]::str($this.logMouseEvent_1($mouseEvent))))
        $graphicItem = $this.getSelectedTool_0()
        if ((-not [JR]::isNull($graphicItem))) {
            $graphicItem.mouseDragged_3($mouseEvent, $this.getXPixelsPerWorkAreaPixel_0(), $this.getYPixelsPerWorkAreaPixel_0())
        }
        $this.requestFocus_0()
        $this.grid.isChanged = $true
        $this.repaint_0()
    }
    [void] mouseMoved_1($mouseEvent) {
        [StatusFactory]::getInstance_0().setStatusNoLog_1(([MouseStrings]::getInstance_0().MOUSE_MOVED_LABEL + [JR]::str($this.logMouseEvent_1($mouseEvent))))
        if (((-not [JR]::isNull($this.getSelectedTool_0())) -and $this.getSelectedTool_0().isActive_0())) {
            $graphicItem = $this.getSelectedTool_0()
            $graphicItem.mouseMoved_3($mouseEvent, $this.getXPixelsPerWorkAreaPixel_0(), $this.getYPixelsPerWorkAreaPixel_0())
        }
        $this.requestFocus_0()
        $this.grid.isChanged = $true
        $this.repaint_0()
    }
    [object] logMouseEvent_1($mouseEvent) {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1([PositionStrings]::getInstance_0().X_LABEL)
        $stringBuffer.appendint_1([JR]::idiv($mouseEvent.getX_0(), $this.getXPixelsPerWorkAreaPixel_0()))
        $stringBuffer.append_1([CommonSeps]::getInstance_0().SPACE)
        $stringBuffer.append_1([PositionStrings]::getInstance_0().Y_LABEL)
        $stringBuffer.appendint_1([JR]::idiv($mouseEvent.getY_0(), $this.getYPixelsPerWorkAreaPixel_0()))
        return $stringBuffer.toString_0()
        return $null
    }
    [void] keyPressed_1($keyEvent) {
        [StatusFactory]::getInstance_0().setStatus_1('Key Pressed')
        try {
            $graphicItemArray = $this.graphicItemHashMap.keySet_0().toArray_0()
            $size = $graphicItemArray.Length
            $index = 0
            for (; ($index -lt $size); $index++) {
                $graphicItemInterface = $this.graphicItemHashMap.get_1($graphicItemArray[$index])
                $keyCode = $keyEvent.getKeyCode_0()
                if ($graphicItemInterface.isActive_0()) {
                    if (([JR]::eq($keyCode, $keyEvent.VK_UP))) {
                        $graphicItemInterface.translate_2(0, [JR]::i32(-1))
                    } elseif (([JR]::eq($keyCode, $keyEvent.VK_DOWN))) {
                        $graphicItemInterface.translate_2(0, 1)
                    } elseif (([JR]::eq($keyCode, $keyEvent.VK_LEFT))) {
                        $graphicItemInterface.translate_2([JR]::i32(-1), 0)
                    } elseif (([JR]::eq($keyCode, $keyEvent.VK_RIGHT))) {
                        $graphicItemInterface.translate_2(1, 0)
                    }
                }
            }
        } catch {
            $jcaughtN90922 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN90922, [Exception])) {
                $e = $jcaughtN90922
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $this.gameInputStrings.KEY_PRESSED, $e)
            } else {
                throw $jcaughtN90922
            }
        }
        if (((-not [JR]::isNull($this.getSelectedTool_0())) -and $this.getSelectedTool_0().isActive_0())) {
            [StatusFactory]::getInstance_0().setStatus_1('Key Pressed for Tool')
            $graphicItem = $this.getSelectedTool_0()
            $graphicItem.keyPressed_1($keyEvent)
        } else {
            $this.setNewTool_0()
        }
        $this.grid.isChanged = $true
        $this.repaint_0()
    }
    [void] keyReleased_1($keyEvent) {
    }
    [void] keyTyped_1($keyEvent) {
    }
    [void] delete_1($evt) {
        $this.getGraphicItemHashMap_0().remove_1($evt.getTreeNode_0())
        $this.workAreaJTreeJPanel.updateTree_0()
        $this.workAreaJTreeJPanel.expand_0()
        $this.workAreaJTreeJPanel.repaint_0()
    }
    [void] deselect_1($evt) {
        $graphicItemInterface = $this.getGraphicItemHashMap_0().get_1($evt.getTreeNode_0())
        if ((-not [JR]::isNull($graphicItemInterface))) {
            $graphicItemInterface.setColor_1([Color]::WHITE)
            $graphicItemInterface.deactivate_0()
            $this.workAreaJTreeJPanel.repaint_0()
        }
    }
    [void] highlight_1($evt) {
        $graphicItemInterface = $this.getGraphicItemHashMap_0().get_1($evt.getTreeNode_0())
        if ((-not [JR]::isNull($graphicItemInterface))) {
            $graphicItemInterface.setColor_1([Color]::YELLOW)
            $graphicItemInterface.activate_0()
            $this.workAreaJTreeJPanel.repaint_0()
        }
    }
    [object] duplicate_0() {
        $newCanvasJPanel = [CanvasJPanel]::new().jinit_CanvasJPanel_4($this.workAreaJTreeJPanel, $this.getSize_0(), $this.getCanvasDimension_0().getWidth_0(), $this.getCanvasDimension_0().getHeight_0())
        $newCanvasJPanel.setGrid_1($this.getGrid_0().getGrid_0())
        $newCanvasJPanel.setAngle_1($this.getAngle_0())
        $newCanvasJPanel.duplicateGraphicItemHashMap_1($this.getGraphicItemHashMap_0())
        $this.workAreaJTreeJPanel.updateTree_0()
        $this.workAreaJTreeJPanel.expand_0()
        $this.workAreaJTreeJPanel.repaint_0()
        return $newCanvasJPanel
        return $null
    }
    [void] duplicate_1($event_) {
        $treeNode = $event_.getTreeNode_0()
        $graphicItem = $this.getGraphicItemHashMap_0().get_1($treeNode)
        if ((-not [JR]::isNull($graphicItem))) {
            $this.duplicateGraphicItem_1($graphicItem)
            $this.workAreaJTreeJPanel.updateTree_0()
            $this.workAreaJTreeJPanel.expand_0()
            $this.workAreaJTreeJPanel.repaint_0()
        }
    }
    [void] rotate_1($event_) {
        $treeNode = $event_.getTreeNode_0()
        $graphicItem = $this.getGraphicItemHashMap_0().get_1($treeNode)
        if ((-not [JR]::isNull($graphicItem))) {
            $graphicItem.addAngle_1($event_.getAngle_0())
        }
    }
    [object] getCanvasDimension_0() {
        return $this.canvasDimension
        return $null
    }
    [void] setCanvasDimension_1($canvasDimension_l) {
        $this.canvasDimension = $canvasDimension_l
    }
    [object] getGrid_0() {
        return $this.grid
        return $null
    }
}


