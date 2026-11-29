# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.generic.configuration.profile.actions.script

class ActionScriptItemJPanel : JPanel {
    [object] $childActionScriptConditionJPanel = $null
    [object] $newActionScriptConditionJPanel = $null
    [object] $newActionScriptInputJPanel = $null
    [object] $removeJPanel = $null
    [object] $scriptItemJPanel = $null

    [void] initFields_ActionScriptItemJPanel() {
    }
    [object] jinit_ActionScriptItemJPanel_0() {
        $this.jinit_JPanel_0()
        $this.initFields_ActionScriptItemJPanel()
        $this.initComponents_0()
        return $this
    }
    [object] getNewActionScriptInputJPanel_0() {
        return $this.newActionScriptInputJPanel
        return $null
    }
    [void] setNewActionScriptInputJPanel_1($newActionScriptInputJPanel_l) {
        $this.newActionScriptInputJPanel = $newActionScriptInputJPanel_l
    }
    [object] getRemoveJPanel_0() {
        return $this.removeJPanel
        return $null
    }
    [void] setRemoveJPanel_1($removeJPanel_l) {
        $this.removeJPanel = $removeJPanel_l
    }
    [object] getScriptItemJPanel_0() {
        return $this.scriptItemJPanel
        return $null
    }
    [void] setScriptItemJPanel_1($scriptItemJPanel_l) {
        $this.scriptItemJPanel = $scriptItemJPanel_l
    }
    [object] getNewActionScriptConditionJPanel_0() {
        return $this.newActionScriptConditionJPanel
        return $null
    }
    [void] setNewActionScriptConditionJPanel_1($newActionScriptConditionJPanel_l) {
        $this.newActionScriptConditionJPanel = $newActionScriptConditionJPanel_l
    }
    [object] getChildActionScriptConditionJPanel_0() {
        return $this.childActionScriptConditionJPanel
        return $null
    }
    [void] setChildActionScriptConditionJPanel_1($childActionScriptConditionJPanel_l) {
        $this.childActionScriptConditionJPanel = $childActionScriptConditionJPanel_l
    }
    [void] initComponents_0() {
        $this.newActionScriptInputJPanel = [JPanel]::new().jinit_JPanel_0()
        $this.childActionScriptConditionJPanel = [JPanel]::new().jinit_JPanel_0()
        $this.newActionScriptConditionJPanel = [JPanel]::new().jinit_JPanel_0()
        $this.scriptItemJPanel = [JPanel]::new().jinit_JPanel_0()
        $this.removeJPanel = [JPanel]::new().jinit_JPanel_0()
        $this.newActionScriptInputJPanel.setLayout_1([GridLayout]::new().jinit_GridLayout_2(1, 0))
        $childActionScriptConditionJPanelLayout = [GroupLayout]::new().jinit_GroupLayout_1($this.childActionScriptConditionJPanel)
        $this.childActionScriptConditionJPanel.setLayout_1($childActionScriptConditionJPanelLayout)
        $childActionScriptConditionJPanelLayout.setHorizontalGroup_1($childActionScriptConditionJPanelLayout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGap_3(0, 229, [JShort]::MAX_VALUE))
        $childActionScriptConditionJPanelLayout.setVerticalGroup_1($childActionScriptConditionJPanelLayout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGap_3(0, 8, [JShort]::MAX_VALUE))
        $this.newActionScriptConditionJPanel.setLayout_1([GridLayout]::new().jinit_GridLayout_2(1, 0))
        $this.scriptItemJPanel.setLayout_1([GridLayout]::new().jinit_GridLayout_2(1, 1))
        $this.removeJPanel.setLayout_1([GridLayout]::new().jinit_GridLayout_2(1, 1))
        $this.removeJPanel.setMinimumSize_1([Dimension]::new().jinit_Dimension_2(30, 20))
        $layout = [GroupLayout]::new().jinit_GroupLayout_1($this)
        $this.setLayout_1($layout)
        $layout.setHorizontalGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGroup_1($layout.createSequentialGroup_0().addComponent_4($this.scriptItemJPanel, [GroupLayout]::PREFERRED_SIZE, 167, [GroupLayout]::PREFERRED_SIZE).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addComponent_4($this.removeJPanel, [GroupLayout]::DEFAULT_SIZE, 56, [JShort]::MAX_VALUE)).addComponent_4($this.newActionScriptInputJPanel, [GroupLayout]::DEFAULT_SIZE, 229, [JShort]::MAX_VALUE).addComponent_4($this.newActionScriptConditionJPanel, [GroupLayout]::DEFAULT_SIZE, 229, [JShort]::MAX_VALUE).addComponent_4($this.childActionScriptConditionJPanel, [GroupLayout]::DEFAULT_SIZE, [GroupLayout]::DEFAULT_SIZE, [JShort]::MAX_VALUE))
        $layout.setVerticalGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGroup_1($layout.createSequentialGroup_0().addGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addComponent_4($this.scriptItemJPanel, [GroupLayout]::DEFAULT_SIZE, 31, [JShort]::MAX_VALUE).addComponent_5($this.removeJPanel, [GroupLayout]::Alignment.TRAILING, [GroupLayout]::DEFAULT_SIZE, 31, [JShort]::MAX_VALUE)).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addComponent_4($this.childActionScriptConditionJPanel, [GroupLayout]::PREFERRED_SIZE, [GroupLayout]::DEFAULT_SIZE, [GroupLayout]::PREFERRED_SIZE).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addComponent_4($this.newActionScriptConditionJPanel, [GroupLayout]::PREFERRED_SIZE, 28, [GroupLayout]::PREFERRED_SIZE).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addComponent_4($this.newActionScriptInputJPanel, [GroupLayout]::PREFERRED_SIZE, 30, [GroupLayout]::PREFERRED_SIZE)))
    }
}


