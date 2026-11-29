# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.workarea

class WorkAreaJPanel : JPanel {
    static [string] $jinterfaces = ' WorkAreaJPanelInterface MyCanvasEventListener EventListener Runnable '
    [object] $logUtil = $null
    [object] $canvasJPanelList = $null
    [object] $canvasHolderJPanel = $null
    [object] $name = $null
    [object] $selectedFrame = 0
    [object] $propertiesJPanel = $null
    [object] $workAreaJTreeJPanel = $null
    [object] $isPlaying = $false
    [object] $innerJPanel = $null
    static [object] $document = $null

    [void] initFields_WorkAreaJPanel() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.isPlaying = $false
    }
    [object] jinit_WorkAreaJPanel_4($name_l, $dimension, $x, $y) {
        $this.jinit_JPanel_0()
        $this.initFields_WorkAreaJPanel()
        try {
            $this.initComponents_0()
            $this.name = $name_l
            $this.initMyComponents_1($dimension)
            $this.workAreaJTreeJPanel = [WorkAreaJTreeJPanel]::new().jinit_WorkAreaJTreeJPanel_1($this.name)
            $canvasJPanel = [CanvasJPanel]::new().jinit_CanvasJPanel_4($this.workAreaJTreeJPanel, $this.getSize_0(), $x, $y)
            $this.canvasJPanelList.add_1($canvasJPanel)
            $this.selectedFrame = 0
            $this.propertiesJPanel.set_1($this.workAreaJTreeJPanel)
            $this.canvasHolderJPanel.add_1($canvasJPanel)
        } catch {
            $jcaughtN78455 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN78455, [Exception])) {
                $e = $jcaughtN78455
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN78455
            }
        }
        return $this
    }
    [object] jinit_WorkAreaJPanel_2($workAreaDom, $dimension) {
        $this.jinit_JPanel_0()
        $this.initFields_WorkAreaJPanel()
        try {
            $this.initComponents_0()
            $this.name = $workAreaDom.getName_0()
            $this.initMyComponents_1($dimension)
            $canvasNodeList = $workAreaDom.getCanvasNodes_0()
            $numberOfFrames = $canvasNodeList.size_0()
            $index = 0
            for (; ($index -lt $numberOfFrames); $index++) {
                $node = $canvasNodeList.get_1($index)
                $canvasJPanel = [CanvasJPanel]::new().jinit_CanvasJPanel_3($this.workAreaJTreeJPanel, $this.getSize_0(), [CanvasDom]::new().jinit_CanvasDom_1($node))
                $this.canvasJPanelList.add_1($canvasJPanel)
            }
            $this.selectedFrame = 0
            $this.canvasHolderJPanel.add_1($this.getCurrentFrame_0())
            $this.propertiesJPanel.set_1($this.workAreaJTreeJPanel)
        } catch {
            $jcaughtN78941 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN78941, [Exception])) {
                $e = $jcaughtN78941
            if ([LOGGING]::contains_1([LOGGING]::LOADINGERROR)) {
                $this.logUtil.put_4('Constructor Error', $this, 'WorkAreaJPanel', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN78941
            }
        }
        return $this
    }
    [void] initMyComponents_1($dimension) {
        $this.workAreaJTreeJPanel = [WorkAreaJTreeJPanel]::new().jinit_WorkAreaJTreeJPanel_1($this.name)
        $this.canvasHolderJPanel = [JPanel]::new().jinit_JPanel_0()
        $this.canvasHolderJPanel.setSize_1($dimension)
        $this.canvasHolderJPanel.setLayout_1([GridLayout]::new().jinit_GridLayout_2(1, 1))
        $this.setSize_1($dimension)
        $this.canvasJPanelList = [LinkedList]::new().jinit_LinkedList_0()
        $gridBagLayout = [GridBagLayout]::new().jinit_GridBagLayout_0()
        $gridBagConstraints = [GridBagConstraints]::new().jinit_GridBagConstraints_0()
        $this.innerJPanel.setLayout_1($gridBagLayout)
        $gridBagConstraints.gridx = 0
        $gridBagConstraints.gridy = 0
        $gridBagConstraints.gridwidth = 1
        $gridBagConstraints.fill = [GridBagConstraints]::BOTH
        $gridBagConstraints.weightx = 0.05
        $gridBagConstraints.weighty = 0.05
        $toolJPanel = [ToolJPanel]::new().jinit_ToolJPanel_0()
        $gridBagLayout.setConstraints_2($toolJPanel, $gridBagConstraints)
        $this.innerJPanel.add_1($toolJPanel)
        $gridBagConstraints = [GridBagConstraints]::new().jinit_GridBagConstraints_0()
        $gridBagConstraints.gridx = 1
        $gridBagConstraints.gridy = 0
        $gridBagConstraints.gridwidth = 6
        $gridBagConstraints.fill = [GridBagConstraints]::BOTH
        $gridBagConstraints.weightx = 1
        $gridBagConstraints.weighty = 1
        $gridBagLayout.setConstraints_2($this.canvasHolderJPanel, $gridBagConstraints)
        $this.innerJPanel.add_1($this.canvasHolderJPanel)
        $gridBagConstraints = [GridBagConstraints]::new().jinit_GridBagConstraints_0()
        $gridBagConstraints.gridx = 8
        $gridBagConstraints.gridy = 0
        $gridBagConstraints.gridwidth = [GridBagConstraints]::REMAINDER
        $gridBagConstraints.fill = [GridBagConstraints]::BOTH
        $gridBagConstraints.weightx = 0.1
        $gridBagConstraints.weighty = 0.1
        $this.propertiesJPanel = [PropertiesJPanel]::new().jinit_PropertiesJPanel_0()
        $gridBagLayout.setConstraints_2($this.propertiesJPanel, $gridBagConstraints)
        $this.innerJPanel.add_1($this.propertiesJPanel)
        [MyCanvasEventService]::addListener_1($this)
    }
    [object] getCanvasHashMap_0() {
        $canvasJPanelHashMap = [StdUtil]::getInstance_0().createHashMap_0()
        $size = $this.canvasJPanelList.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $canvasJPanel = $this.canvasJPanelList.get_1($index)
            $canvasJPanelHashMap.put_2($canvasJPanel.getTreeNode_0(), $index)
        }
        return $canvasJPanelHashMap
        return $null
    }
    [void] play_0() {
        $this.isPlaying = $true
    }
    [void] stop_0() {
        $this.isPlaying = $false
    }
    [object] isPlaying_0() {
        return $this.isPlaying
        return $null
    }
    [object] getName_0() {
        return $this.name
        return $null
    }
    [void] setName_1($value) {
        $this.name = $value
    }
    [void] disableCanvas_0() {
        $this.canvasHolderJPanel.removeAll_0()
    }
    [void] enableCanvas_0() {
        $this.canvasHolderJPanel.add_1($this.getCurrentFrame_0())
    }
    [void] deselect_0() {
        ([JPanel]$this).setVisible_1($false)
    }
    [void] select_0() {
        ([JPanel]$this).setVisible_1($true)
        if (([JR]::eq($this.canvasHolderJPanel.getComponentCount_0(), 1))) {
            $component = $this.canvasHolderJPanel.getComponent_1(0)
            if ((-not [JR]::isNull($component))) {
                $component.repaint_0()
            }
        }
    }
    [void] changeZoom_1($factor) {
        $size = $this.canvasJPanelList.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $canvasJPanel = $this.canvasJPanelList.get_1($index)
            $canvasJPanel.getGrid_0().setZoom_1([JR]::i32($canvasJPanel.getGrid_0().getZoom_0() + $factor))
        }
    }
    [object] getCurrentFrame_0() {
        return $this.canvasJPanelList.get_1($this.selectedFrame)
        return $null
    }
    [void] initDuplicate_1($newCanvasJPanel) {
        if ((-not [JR]::isNull($newCanvasJPanel))) {
            $this.canvasJPanelList.add_1($newCanvasJPanel)
            $this.select_1([JR]::i32($this.canvasJPanelList.size_0() - 1))
        }
    }
    [void] duplicate_1([object]$treeNode) {
        $canvasJPanelHashMap = $this.getCanvasHashMap_0()
        if ($canvasJPanelHashMap.containsKey_1($treeNode)) {
            $frameInteger = $canvasJPanelHashMap.get_1($treeNode)
            $canvasJPanel = $this.canvasJPanelList.get_1($frameInteger.intValue_0())
            $this.initDuplicate_1($canvasJPanel.duplicate_0())
        }
    }
    [void] autoRotate_2($increments, $totalAngle) {
        $incrementAngle = ([JR]::idiv($totalAngle, $increments))
        $index = 1
        for (; ($index -lt $increments); $index++) {
            $canvasJPanel = $this.getCurrentFrame_0()
            $newCanvasJPanel = $canvasJPanel.duplicate_0()
            $newCanvasJPanel.setAngle_1([JR]::imul($incrementAngle, $index))
            $this.initDuplicate_1($newCanvasJPanel)
        }
    }
    [void] explodeAll_0() {
        $canvasJPanel = $this.getCurrentFrame_0()
        $canvasJPanel.explodeAll_0()
    }
    [void] autoExplode_2($numberOfFrames, $explodeType) {
        $index = 1
        for (; ($index -lt $numberOfFrames); $index++) {
            $canvasJPanel = $this.getCurrentFrame_0()
            $newCanvasJPanel = $canvasJPanel.duplicate_0()
            $newCanvasJPanel.explode_2([JR]::i32($index + 1), $explodeType)
            $this.initDuplicate_1($newCanvasJPanel)
        }
    }
    [void] autoMirror_0() {
        $canvasJPanel = $this.getCurrentFrame_0()
        $newCanvasJPanel = $canvasJPanel.duplicate_0()
        $newCanvasJPanel.mirror_0()
        $this.initDuplicate_1($newCanvasJPanel)
    }
    [void] select_1([int]$index) {
        if (($index -lt $this.canvasJPanelList.size_0())) {
            $canvasJPanel = $this.canvasJPanelList.get_1($index)
            if ((-not [JR]::isNull($canvasJPanel))) {
                $this.canvasHolderJPanel.removeAll_0()
                $this.canvasHolderJPanel.add_1($canvasJPanel)
                $this.selectedFrame = $index
                $canvasJPanel.changed_0()
                $this.canvasHolderJPanel.repaint_0()
                $canvasJPanel.repaint_0()
            }
        }
    }
    [void] select_1([object]$treeNode) {
        $canvasJPanelHashMap = $this.getCanvasHashMap_0()
        $frameInteger = $canvasJPanelHashMap.get_1($treeNode)
        if ((-not [JR]::isNull($frameInteger))) {
            $this.select_1($frameInteger.intValue_0())
        }
    }
    static [object] getDocument_0() {
        return [WorkAreaJPanel]::document
        return $null
    }
    [object] toDocument_0() {
        [WorkAreaJPanel]::document = [DomHelper]::getInstance_0().createDocument_0()
        $workAreaNode = [WorkAreaJPanel]::document.createElement_1([WorkAreaDom]::WORKAREA)
        $nameNode = [WorkAreaJPanel]::document.createElement_1([WorkAreaDom]::NAME_4)
        $nameTextNode = [WorkAreaJPanel]::document.createTextNode_1($this.name)
        $nameNode.appendChild_1($nameTextNode)
        $framesNode = [WorkAreaJPanel]::document.createElement_1([WorkAreaDom]::FRAMES)
        $size = $this.canvasJPanelList.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $canvasJPanel = $this.canvasJPanelList.get_1($index)
            $framesNode.appendChild_1($canvasJPanel.toDom_0())
        }
        $workAreaNode.appendChild_1($nameNode)
        $workAreaNode.appendChild_1($framesNode)
        [WorkAreaJPanel]::document.appendChild_1($workAreaNode)
        return [WorkAreaJPanel]::document
        return $null
    }
    [void] initComponents_0() {
        $this.innerJPanel = [JPanel]::new().jinit_JPanel_0()
        $this.setLayout_1([GridLayout]::new().jinit_GridLayout_2(1, 1))
        $this.innerJPanel.addKeyListener_1([WorkAreaJPanel_WorkAreaJPanel_Anon_initComponents_1]::new().jinit_WorkAreaJPanel_WorkAreaJPanel_Anon_initComponents_1_1($this))
        $this.add_1($this.innerJPanel)
    }
    [void] innerJPanelKeyReleased_1($evt) {
        [StatusFactory]::getInstance_0().setStatus_1('Key Pressed1')
    }
    [void] innerJPanelKeyPressed_1($evt) {
        [StatusFactory]::getInstance_0().setStatus_1('Key Pressed2')
    }
    [void] innerJPanelKeyTyped_1($evt) {
        [StatusFactory]::getInstance_0().setStatus_1('Key Pressed3')
    }
    [void] keyPressed_1($keyEvent) {
        $this.getCurrentFrame_0().keyPressed_1($keyEvent)
    }
    [void] keyReleased_1($keyEvent) {
    }
    [void] keyTyped_1($keyEvent) {
    }
    [void] delete_1($evt) {
        $canvasJPanelHashMap = $this.getCanvasHashMap_0()
        if ($canvasJPanelHashMap.containsKey_1($evt.getTreeNode_0())) {
            $this.canvasHolderJPanel.removeAll_0()
            $frameInt = $canvasJPanelHashMap.get_1($evt.getTreeNode_0())
            $this.canvasJPanelList.remove_1($frameInt.intValue_0())
            $this.select_1($frameInt.intValue_0())
        }
    }
    [void] duplicate_1([object]$evt) {
        $this.duplicate_1($evt.getTreeNode_0())
    }
    [void] select_1([object]$evt) {
        $this.select_1($evt.getTreeNode_0())
        [StatusFactory]::getInstance_0().setStatus_1('Frame Selected')
    }
    [void] rotate_1($evt) {
        $canvasJPanelHashMap = $this.getCanvasHashMap_0()
        $treeNode = $evt.getTreeNode_0()
        $frameInt = $canvasJPanelHashMap.get_1($evt.getTreeNode_0())
        $canvasJPanel = $this.canvasJPanelList.get_1($frameInt.intValue_0())
        if ((-not [JR]::isNull($canvasJPanel))) {
            $canvasJPanel.addAngle_1($evt.getAngle_0())
            $this.select_1($frameInt.intValue_0())
        }
        [StatusFactory]::getInstance_0().setStatus_1('Canvas Rotated')
    }
    [void] explode_1($evt) {
        $this.explodeAll_0()
    }
    [void] autoExplode_1($evt) {
        $this.autoExplode_2(10, 0)
    }
    [void] center_0() {
        $canvasJPanel = $this.getCurrentFrame_0()
        $canvasJPanel.center_0()
    }
    [void] center_1($evt) {
        $this.center_0()
    }
    [void] run_0() {
        try {
            while ($true) {
                if ($this.isPlaying_0()) {
                    $size = $this.canvasJPanelList.size_0()
                    $index = 0
                    for (; ($index -lt $size); $index++) {
                        if ((-not $this.isPlaying_0())) {
                            break
                        }
                        $this.select_1($index)
                        [Thread]::sleep_1(100)
                    }
                } else {
                    [Thread]::sleep_1(500)
                }
                [Thread]::sleep_1(250)
            }
        } catch {
            $jcaughtN87049 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN87049, [Exception])) {
                $e = $jcaughtN87049
            } else {
                throw $jcaughtN87049
            }
        }
    }
}

class WorkAreaJPanel_WorkAreaJPanel_Anon_initComponents_1 : KeyAdapter {
    [object] $jouter = $null

    [void] initFields_WorkAreaJPanel_WorkAreaJPanel_Anon_initComponents_1() {
    }
        [object] jinit_WorkAreaJPanel_WorkAreaJPanel_Anon_initComponents_1_1($jouter_l) {
            $this.jinit_KeyAdapter_0()
            $this.initFields_WorkAreaJPanel_WorkAreaJPanel_Anon_initComponents_1()
            $this.jouter = $jouter_l
            return $this
        }
        [void] keyTyped_1($evt) {
            $this.jouter.innerJPanelKeyTyped_1($evt)
        }
        [void] keyPressed_1($evt) {
            $this.jouter.innerJPanelKeyPressed_1($evt)
        }
        [void] keyReleased_1($evt) {
            $this.jouter.innerJPanelKeyReleased_1($evt)
        }
}


