# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.generic.configuration.profile.actions.script

class RemoveActionScriptItemJPanel : Panel {
    [object] $logUtil = $null
    [object] $genericProfileActionJPanel = $null
    [object] $profileActionScriptConditionInterface = $null
    [object] $removeJButton = $null

    [void] initFields_RemoveActionScriptItemJPanel() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_RemoveActionScriptItemJPanel_2($genericProfileActionJPanel_l, $profileActionScriptConditionInterface_l) {
        $this.jinit_Panel_0()
        $this.initFields_RemoveActionScriptItemJPanel()
        $this.initComponents_0()
        $this.genericProfileActionJPanel = $genericProfileActionJPanel_l
        $this.profileActionScriptConditionInterface = $profileActionScriptConditionInterface_l
        return $this
    }
    [void] initComponents_0() {
        $this.removeJButton = [JButton]::new().jinit_JButton_0()
        $this.setLayout_1([GridLayout]::new().jinit_GridLayout_0())
        $this.removeJButton.setText_1('Remove')
        $this.removeJButton.addActionListener_1([RemoveActionScriptItemJPanel_RemoveActionScriptItemJPanel_Anon_initComponents_1]::new().jinit_RemoveActionScriptItemJPanel_RemoveActionScriptItemJPanel_Anon_initComponents_1_1($this))
        $this.add_1($this.removeJButton)
    }
    [void] removeJButtonActionPerformed_1($evt) {
        $genericProfileAction = $this.genericProfileActionJPanel.getGenericProfileAction_0()
        if (([JR]::isNull($genericProfileAction))) {
            $this.logUtil.putF_3('GenericProfileAction was null', $this, 'removeJButtonActionPerformed')
            return
        }
        $genericProfileAction.getGenericProfileActionScript_0().removeCondition_1($this.profileActionScriptConditionInterface)
        $this.genericProfileActionJPanel.updateProfileActionUI_0()
    }
}

class RemoveActionScriptItemJPanel_RemoveActionScriptItemJPanel_Anon_initComponents_1 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_RemoveActionScriptItemJPanel_RemoveActionScriptItemJPanel_Anon_initComponents_1() {
    }
        [object] jinit_RemoveActionScriptItemJPanel_RemoveActionScriptItemJPanel_Anon_initComponents_1_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_RemoveActionScriptItemJPanel_RemoveActionScriptItemJPanel_Anon_initComponents_1()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.removeJButtonActionPerformed_1($evt)
        }
}


