# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.generic.configuration.profile.actions.script

class GenericProfileActionScriptJPanel : JPanel {
    static [string] $jinterfaces = ' JTreeInterface '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $defaultMutableTreeNode = $null
    [object] $genericProfileActionScript = $null
    [object] $actionScriptJTree = $null
    [object] $jScrollPane1 = $null

    [void] initFields_GenericProfileActionScriptJPanel() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.defaultMutableTreeNode = [DefaultMutableTreeNode]::new().jinit_DefaultMutableTreeNode_1('Root')
    }
    [object] jinit_GenericProfileActionScriptJPanel_0() {
        $this.jinit_JPanel_0()
        $this.initFields_GenericProfileActionScriptJPanel()
        $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.CONSTRUCTOR)
        $this.initComponents_0()
        return $this
    }
    [void] updateJTree_0() {
        $defaultTreeModel = [DefaultTreeModel]::new().jinit_DefaultTreeModel_1($this.getGenericProfileActionScript_0())
        $this.getActionScriptJTree_0().setModel_1($defaultTreeModel)
        $this.repaint_0()
        $this.logUtil.putF_3('Updated UI', $this, 'updateJTree')
    }
    [object] getGenericProfileActionScript_0() {
        return $this.genericProfileActionScript
        return $null
    }
    [void] setGenericProfileActionScript_1($genericProfileActionScript_l) {
        $this.genericProfileActionScript = $genericProfileActionScript_l
    }
    [object] getActionScriptJTree_0() {
        return $this.actionScriptJTree
        return $null
    }
    [void] setActionScriptJTree_1($actionScriptJTree_l) {
        $this.actionScriptJTree = $actionScriptJTree_l
    }
    [void] initComponents_0() {
        $this.jScrollPane1 = [JScrollPane]::new().jinit_JScrollPane_0()
        $this.actionScriptJTree = [JTree]::new().jinit_JTree_0()
        $this.setLayout_1([GridLayout]::new().jinit_GridLayout_2(1, 0))
        $this.actionScriptJTree.setPreferredSize_1([Dimension]::new().jinit_Dimension_2(500, 500))
        $this.actionScriptJTree.addMouseListener_1([GenericProfileActionScriptJPanel_GenericProfileActionScriptJPanel_Anon_initComponents_1]::new().jinit_GenericProfileActionScriptJPanel_GenericProfileActionScriptJPanel_Anon_initComponents_1_1($this))
        $this.jScrollPane1.setViewportView_1($this.actionScriptJTree)
        $this.add_1($this.jScrollPane1)
    }
    [void] actionScriptJTreeMouseReleased_1($evt) {
        $button = $evt.getButton_0()
        if (([JR]::eq($button, [MouseEvent]::BUTTON3))) {
            $treePath = $this.getActionScriptJTree_0().getSelectionPath_0()
            if ((-not [JR]::isNull($treePath))) {
                $anyType = $treePath.getLastPathComponent_0()
                if ([JR]::instanceOf($anyType, [CustomTreeNodeInterface])) {
                    $customTreeNodeInterface = $anyType
                    $jPopupMenu = $customTreeNodeInterface.getJPopupMenu_0()
                    $jPopupMenu.show_3($evt.getSource_0(), $evt.getX_0(), $evt.getY_0())
                }
            }
        }
    }
    [void] actionScriptJTreeMouseClicked_1($evt) {
    }
}

class GenericProfileActionScriptJPanel_GenericProfileActionScriptJPanel_Anon_initComponents_1 : MouseAdapter {
    [object] $jouter = $null

    [void] initFields_GenericProfileActionScriptJPanel_GenericProfileActionScriptJPanel_Anon_initComponents_1() {
    }
        [object] jinit_GenericProfileActionScriptJPanel_GenericProfileActionScriptJPanel_Anon_initComponents_1_1($jouter_l) {
            $this.jinit_MouseAdapter_0()
            $this.initFields_GenericProfileActionScriptJPanel_GenericProfileActionScriptJPanel_Anon_initComponents_1()
            $this.jouter = $jouter_l
            return $this
        }
        [void] mouseClicked_1($evt) {
            $this.jouter.actionScriptJTreeMouseClicked_1($evt)
        }
        [void] mouseReleased_1($evt) {
            $this.jouter.actionScriptJTreeMouseReleased_1($evt)
        }
}


