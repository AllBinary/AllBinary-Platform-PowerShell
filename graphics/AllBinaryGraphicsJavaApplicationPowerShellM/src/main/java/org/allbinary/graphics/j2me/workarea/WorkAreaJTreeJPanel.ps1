# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.workarea

class WorkAreaJTreeJPanel : JPanel {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $rootTreeNode = $null
    [object] $workAreaJTree = $null
    [object] $highlightedBasicArrayList = $null
    [object] $copyJMenuItem = $null
    [object] $deleteJMenuItem = $null
    [object] $itemJPopupMenu = $null
    [object] $itemJScrollPane1 = $null
    [object] $rotateJMenuItem = $null
    [object] $workAreaPropertiesJPanel = $null

    [void] initFields_WorkAreaJTreeJPanel() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_WorkAreaJTreeJPanel_1($workAreaName) {
        $this.jinit_JPanel_0()
        $this.initFields_WorkAreaJTreeJPanel()
        $this.initComponents_0()
        $this.rootTreeNode = [DefaultMutableTreeNode]::new().jinit_DefaultMutableTreeNode_1($workAreaName)
        $this.workAreaPropertiesJPanel.removeAll_0()
        $this.updateTree_0()
        $this.highlightedBasicArrayList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        return $this
    }
    [void] add_1($treeNode) {
        $this.rootTreeNode.add_1($treeNode)
    }
    [void] updateTree_0() {
        $this.workAreaJTree = [JTree]::new().jinit_JTree_1($this.rootTreeNode)
        $this.workAreaJTree.addMouseListener_1([WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_updateTree_1]::new().jinit_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_updateTree_1_1($this))
        $this.workAreaPropertiesJPanel.removeAll_0()
        $this.workAreaPropertiesJPanel.add_1($this.workAreaJTree)
    }
    [object] getNode_1([array]$treePathArray) {
        $basicArrayList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        if ((-not [JR]::isNull($treePathArray))) {
            $index = 0
            for (; ($index -lt $treePathArray.Length); $index++) {
                $basicArrayList.add_1($this.getNode_1($treePathArray[$index]))
            }
        }
        return $basicArrayList
        return $null
    }
    [object] getNode_1([object]$treePath) {
        if ((-not [JR]::isNull($treePath))) {
            $obj = $treePath.getPath_0()
            if ((-not [JR]::isNull($obj))) {
                $node = $obj[[JR]::i32($obj.Length - 1)]
                return $node
            }
        }
        return $null
        return $null
    }
    [void] deselectAll_0() {
        $size = $this.highlightedBasicArrayList.size_0()
        $this.logUtil.putF_3(('size: ' + [JR]::str($size)), $this, 'deselectAll')
        $index = 0
        for (; ($index -lt $size); $index++) {
            $node = $this.highlightedBasicArrayList.get_1($index)
            [MyGraphicItemEventService]::fire_1([MyGraphicItemEvent]::new().jinit_MyGraphicItemEvent_1([MyGraphicItemEventSource]::new().jinit_MyGraphicItemEventSource_2([MyGraphicItemEventService]::DESELECT, $node)))
        }
        $this.highlightedBasicArrayList.clear_0()
    }
    [void] selectGraphicItem_1($node) {
        $this.highlightedBasicArrayList.add_1($node)
        [MyGraphicItemEventService]::fire_1([MyGraphicItemEvent]::new().jinit_MyGraphicItemEvent_1([MyGraphicItemEventSource]::new().jinit_MyGraphicItemEventSource_2([MyGraphicItemEventService]::SELECT, $node)))
    }
    [void] removeGraphicItem_1($node) {
        [MyGraphicItemEventService]::fire_1([MyGraphicItemEvent]::new().jinit_MyGraphicItemEvent_1([MyGraphicItemEventSource]::new().jinit_MyGraphicItemEventSource_2([MyGraphicItemEventService]::DELETE, $node)))
    }
    [void] removeCanvas_1($node) {
        [MyCanvasEventService]::fire_1([MyCanvasEvent]::new().jinit_MyCanvasEvent_1([MyCanvasEventSource]::new().jinit_MyCanvasEventSource_2([MyCanvasEventService]::DELETE, $node)))
    }
    [void] remove_1($treePath) {
        $node = $this.getNode_1($treePath)
        if ((-not [JR]::isNull($node))) {
            if ([JR]::instanceOf($node.getUserObject_0(), [CanvasTreeLabel])) {
                $this.removeCanvas_1($node)
            } else {
                $this.removeGraphicItem_1($node)
            }
        }
        $parent = $node.getParent_0()
        $parent.remove_1($node)
    }
    [void] copy_0() {
        $treePath = $this.workAreaJTree.getSelectionPath_0()
        $this.copy_1($treePath)
        $this.updateTree_0()
        $this.expand_0()
        $this.repaint_0()
    }
    [void] copy_1($treePath) {
        $node = $this.getNode_1($treePath)
        if ((-not [JR]::isNull($node))) {
            if ([JR]::instanceOf($node.getUserObject_0(), [CanvasTreeLabel])) {
                [MyCanvasEventService]::fire_1([MyCanvasEvent]::new().jinit_MyCanvasEvent_1([MyCanvasEventSource]::new().jinit_MyCanvasEventSource_2([MyCanvasEventService]::DUPLICATE, $node)))
            } else {
                [MyGraphicItemEventService]::fire_1([MyGraphicItemEvent]::new().jinit_MyGraphicItemEvent_1([MyGraphicItemEventSource]::new().jinit_MyGraphicItemEventSource_2([MyGraphicItemEventService]::DUPLICATE, $node)))
            }
        }
    }
    [void] rotate_2($treePath, $angle) {
        $node = $this.getNode_1($treePath)
        if ((-not [JR]::isNull($node))) {
            if ([JR]::instanceOf($node.getUserObject_0(), [CanvasTreeLabel])) {
                [MyCanvasEventService]::fire_1([MyCanvasEvent]::new().jinit_MyCanvasEvent_1([MyCanvasEventSource]::new().jinit_MyCanvasEventSource_3([MyCanvasEventService]::ROTATE, $angle, $node)))
            } else {
                [MyGraphicItemEventService]::fire_1([MyGraphicItemEvent]::new().jinit_MyGraphicItemEvent_1([MyGraphicItemEventSource]::new().jinit_MyGraphicItemEventSource_3([MyGraphicItemEventService]::ROTATE, $angle, $node)))
            }
        }
    }
    [object] getRootTreeNode_0() {
        return $this.rootTreeNode
        return $null
    }
    [void] expand_0() {
        $this.workAreaJTree.expandRow_1(0)
        $this.workAreaJTree.expandRow_1(1)
    }
    [void] expand_1($treePath) {
        $this.workAreaJTree.expandPath_1($treePath)
    }
    [void] initComponents_0() {
        $this.itemJPopupMenu = [JPopupMenu]::new().jinit_JPopupMenu_0()
        $this.deleteJMenuItem = [JMenuItem]::new().jinit_JMenuItem_0()
        $this.copyJMenuItem = [JMenuItem]::new().jinit_JMenuItem_0()
        $this.rotateJMenuItem = [JMenuItem]::new().jinit_JMenuItem_0()
        $this.itemJScrollPane1 = [JScrollPane]::new().jinit_JScrollPane_0()
        $this.workAreaPropertiesJPanel = [JPanel]::new().jinit_JPanel_0()
        $this.itemJPopupMenu.addPopupMenuListener_1([WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_1]::new().jinit_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_1_1($this))
        $this.deleteJMenuItem.setText_1('Delete')
        $this.deleteJMenuItem.addMouseListener_1([WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_2]::new().jinit_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_2_1($this))
        $this.itemJPopupMenu.add_1($this.deleteJMenuItem)
        $this.copyJMenuItem.setText_1('Copy')
        $this.copyJMenuItem.addMouseListener_1([WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_3]::new().jinit_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_3_1($this))
        $this.itemJPopupMenu.add_1($this.copyJMenuItem)
        $this.rotateJMenuItem.setText_1('Rotate 45*')
        $this.rotateJMenuItem.addMouseListener_1([WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_4]::new().jinit_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_4_1($this))
        $this.itemJPopupMenu.add_1($this.rotateJMenuItem)
        $this.setLayout_1([GridLayout]::new().jinit_GridLayout_2(1, 1))
        $this.workAreaPropertiesJPanel.addMouseListener_1([WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_5]::new().jinit_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_5_1($this))
        $this.workAreaPropertiesJPanel.setLayout_1([GridLayout]::new().jinit_GridLayout_2(1, 0))
        $this.itemJScrollPane1.setViewportView_1($this.workAreaPropertiesJPanel)
        $this.add_1($this.itemJScrollPane1)
    }
    [void] rotateJMenuItemMousePressed_1($evt) {
        try {
            $treePath = $this.workAreaJTree.getSelectionPath_0()
            $this.rotate_2($treePath, 45)
            $this.updateTree_0()
            $this.expand_0()
            $this.repaint_0()
        } catch {
            $jcaughtN77203 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN77203, [Exception])) {
                $e = $jcaughtN77203
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'rotateJMenuItemMousePressed', $e)
            } else {
                throw $jcaughtN77203
            }
        }
    }
    [void] workAreaJTreeMousePressed_1($evt) {
        try {
            $selectedTreePathArray = $this.workAreaJTree.getSelectionPaths_0()
            $list = $this.getNode_1($selectedTreePathArray)
            if (($list.size_0() -gt 0)) {
                if (([JR]::eq((($evt.getModifiers_0() -band $evt.BUTTON3_MASK)), $evt.BUTTON3_MASK))) {
                    $index = 0
                    for (; ($index -lt $selectedTreePathArray.Length); $index++) {
                        $defaultMutableTreeNode = $list.get_1($index)
                        if ([JR]::instanceOf($defaultMutableTreeNode.getUserObject_0(), [CanvasTreeLabel])) {
                            $this.itemJPopupMenu.show_3($this, $evt.getX_0(), $evt.getY_0())
                        } else {
                            $this.itemJPopupMenu.show_3($this, $evt.getX_0(), $evt.getY_0())
                        }
                    }
                }
                if (([JR]::eq((($evt.getModifiers_0() -band $evt.BUTTON1_MASK)), $evt.BUTTON1_MASK))) {
                    $this.deselectAll_0()
                    $index = 0
                    for (; ($index -lt $selectedTreePathArray.Length); $index++) {
                        $defaultMutableTreeNode = $list.get_1($index)
                        if ([JR]::instanceOf($defaultMutableTreeNode.getUserObject_0(), [CanvasTreeLabel])) {
                            [MyCanvasEventService]::fire_1([MyCanvasEvent]::new().jinit_MyCanvasEvent_1([MyCanvasEventSource]::new().jinit_MyCanvasEventSource_2([MyCanvasEventService]::SELECT, $defaultMutableTreeNode)))
                        } else {
                            $this.selectGraphicItem_1($defaultMutableTreeNode)
                        }
                    }
                }
            }
        } catch {
            $jcaughtN77493 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN77493, [Exception])) {
                $e = $jcaughtN77493
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'workAreaJTreeMousePressed', $e)
            } else {
                throw $jcaughtN77493
            }
        }
    }
    [void] itemJPopupMenuPopupMenuWillBecomeInvisible_1($evt) {
    }
    [void] itemJPopupMenuPopupMenuWillBecomeVisible_1($evt) {
    }
    [void] copyJMenuItemMousePressed_1($evt) {
        try {
            $this.copy_0()
        } catch {
            $jcaughtN78702 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN78702, [Exception])) {
                $e = $jcaughtN78702
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'copyJMenuItemMousePressed', $e)
            } else {
                throw $jcaughtN78702
            }
        }
    }
    [void] deleteJMenuItemMousePressed_1($evt) {
        try {
            $selectedTreePathArray = $this.workAreaJTree.getSelectionPaths_0()
            $index = 0
            for (; ($index -lt $selectedTreePathArray.Length); $index++) {
                $treePath = $selectedTreePathArray[$index]
                $this.remove_1($treePath)
                $this.updateTree_0()
                $this.expand_0()
                $this.repaint_0()
            }
        } catch {
            $jcaughtN78886 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN78886, [Exception])) {
                $e = $jcaughtN78886
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'deleteJMenuItemMousePressed', $e)
            } else {
                throw $jcaughtN78886
            }
        }
    }
    [void] workAreaPropertiesJPanelMousePressed_1($evt) {
    }
}

class WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_updateTree_1 : MouseAdapter {
    [object] $jouter = $null

    [void] initFields_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_updateTree_1() {
    }
        [object] jinit_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_updateTree_1_1($jouter_l) {
            $this.jinit_MouseAdapter_0()
            $this.initFields_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_updateTree_1()
            $this.jouter = $jouter_l
            return $this
        }
        [void] mousePressed_1($evt) {
            $this.jouter.workAreaJTreeMousePressed_1($evt)
        }
}

class WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_1 : JObject {
    static [string] $jinterfaces = ' PopupMenuListener '
    [object] $jouter = $null

    [void] initFields_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_1() {
    }
        [object] jinit_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_1_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_1()
            $this.jouter = $jouter_l
            return $this
        }
        [void] popupMenuCanceled_1($evt) {
        }
        [void] popupMenuWillBecomeInvisible_1($evt) {
            $this.jouter.itemJPopupMenuPopupMenuWillBecomeInvisible_1($evt)
        }
        [void] popupMenuWillBecomeVisible_1($evt) {
            $this.jouter.itemJPopupMenuPopupMenuWillBecomeVisible_1($evt)
        }
}

class WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_2 : MouseAdapter {
    [object] $jouter = $null

    [void] initFields_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_2() {
    }
        [object] jinit_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_2_1($jouter_l) {
            $this.jinit_MouseAdapter_0()
            $this.initFields_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_2()
            $this.jouter = $jouter_l
            return $this
        }
        [void] mousePressed_1($evt) {
            $this.jouter.deleteJMenuItemMousePressed_1($evt)
        }
}

class WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_3 : MouseAdapter {
    [object] $jouter = $null

    [void] initFields_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_3() {
    }
        [object] jinit_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_3_1($jouter_l) {
            $this.jinit_MouseAdapter_0()
            $this.initFields_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_3()
            $this.jouter = $jouter_l
            return $this
        }
        [void] mousePressed_1($evt) {
            $this.jouter.copyJMenuItemMousePressed_1($evt)
        }
}

class WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_4 : MouseAdapter {
    [object] $jouter = $null

    [void] initFields_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_4() {
    }
        [object] jinit_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_4_1($jouter_l) {
            $this.jinit_MouseAdapter_0()
            $this.initFields_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_4()
            $this.jouter = $jouter_l
            return $this
        }
        [void] mousePressed_1($evt) {
            $this.jouter.rotateJMenuItemMousePressed_1($evt)
        }
}

class WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_5 : MouseAdapter {
    [object] $jouter = $null

    [void] initFields_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_5() {
    }
        [object] jinit_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_5_1($jouter_l) {
            $this.jinit_MouseAdapter_0()
            $this.initFields_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_5()
            $this.jouter = $jouter_l
            return $this
        }
        [void] mousePressed_1($evt) {
            $this.jouter.workAreaPropertiesJPanelMousePressed_1($evt)
        }
}


