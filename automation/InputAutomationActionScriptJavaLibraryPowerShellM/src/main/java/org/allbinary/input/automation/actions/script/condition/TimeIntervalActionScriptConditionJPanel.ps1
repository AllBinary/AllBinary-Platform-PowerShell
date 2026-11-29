# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script.condition

class TimeIntervalActionScriptConditionJPanel : JPanel {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $timeIntervalActionScriptConditionInterface = $null
    [object] $jLabel1 = $null
    [object] $jLabel2 = $null
    [object] $okJButton = $null
    [object] $timeIntervalActionJButton = $null
    [object] $timeIntervalActionJDialog = $null
    [object] $timeIntervalJTextField = $null
    [object] $titleJLabel = $null

    [void] initFields_TimeIntervalActionScriptConditionJPanel() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_TimeIntervalActionScriptConditionJPanel_1($timeIntervalActionScriptConditionInterface_l) {
        $this.jinit_JPanel_0()
        $this.initFields_TimeIntervalActionScriptConditionJPanel()
        $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.CONSTRUCTOR)
        $this.initComponents_0()
        $this.timeIntervalActionScriptConditionInterface = $timeIntervalActionScriptConditionInterface_l
        $this.set_0()
        return $this
    }
    [void] set_0() {
        $this.getTimeIntervalJTextField_0().setText_1([JInteger]::toString_1($this.timeIntervalActionScriptConditionInterface.getTimeDelayHelper_0().delay))
        $this.timeIntervalActionScriptConditionInterface.log_0()
    }
    [void] update_0() {
        $this.timeIntervalActionScriptConditionInterface.getTimeDelayHelper_0().delay = [JInteger]::valueOf_1($this.getTimeIntervalJTextField_0().getText_0())
        $this.timeIntervalActionScriptConditionInterface.log_0()
    }
    [object] getTimeIntervalJTextField_0() {
        return $this.timeIntervalJTextField
        return $null
    }
    [void] setTimeIntervalJTextField_1($timeIntervalJTextField_l) {
        $this.timeIntervalJTextField = $timeIntervalJTextField_l
    }
    [object] getTimeIntervalActionJDialog_0() {
        return $this.timeIntervalActionJDialog
        return $null
    }
    [void] setTimeIntervalActionJDialog_1($timeIntervalActionJDialog_l) {
        $this.timeIntervalActionJDialog = $timeIntervalActionJDialog_l
    }
    [void] initComponents_0() {
        $this.timeIntervalActionJDialog = [JDialog]::new().jinit_JDialog_0()
        $this.titleJLabel = [JLabel]::new().jinit_JLabel_0()
        $this.okJButton = [JButton]::new().jinit_JButton_0()
        $this.jLabel2 = [JLabel]::new().jinit_JLabel_0()
        $this.timeIntervalJTextField = [JTextField]::new().jinit_JTextField_0()
        $this.timeIntervalActionJButton = [JButton]::new().jinit_JButton_0()
        $this.jLabel1 = [JLabel]::new().jinit_JLabel_0()
        $this.timeIntervalActionJDialog.setMinimumSize_1([Dimension]::new().jinit_Dimension_2(250, 150))
        $this.titleJLabel.setText_1('Time Interval Condition Options')
        $this.okJButton.setText_1('OK')
        $this.okJButton.addActionListener_1([TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_1]::new().jinit_TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_1_1($this))
        $this.jLabel2.setText_1('Time (ms):')
        $timeIntervalActionJDialogLayout = [GroupLayout]::new().jinit_GroupLayout_1($this.timeIntervalActionJDialog.getContentPane_0())
        $this.timeIntervalActionJDialog.getContentPane_0().setLayout_1($timeIntervalActionJDialogLayout)
        $timeIntervalActionJDialogLayout.setHorizontalGroup_1($timeIntervalActionJDialogLayout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGroup_1($timeIntervalActionJDialogLayout.createSequentialGroup_0().addGroup_1($timeIntervalActionJDialogLayout.createParallelGroup_1([GroupLayout]::Alignment.TRAILING).addGroup_2([GroupLayout]::Alignment.LEADING, $timeIntervalActionJDialogLayout.createSequentialGroup_0().addGap_3(82, 82, 82).addComponent_1($this.okJButton)).addGroup_2([GroupLayout]::Alignment.LEADING, $timeIntervalActionJDialogLayout.createSequentialGroup_0().addGap_3(32, 32, 32).addGroup_1($timeIntervalActionJDialogLayout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGroup_1($timeIntervalActionJDialogLayout.createSequentialGroup_0().addComponent_1($this.jLabel2).addGap_3(16, 16, 16).addComponent_4($this.timeIntervalJTextField, [GroupLayout]::DEFAULT_SIZE, 85, [JShort]::MAX_VALUE)).addComponent_1($this.titleJLabel)))).addContainerGap_2(36, [JShort]::MAX_VALUE)))
        $timeIntervalActionJDialogLayout.setVerticalGroup_1($timeIntervalActionJDialogLayout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGroup_1($timeIntervalActionJDialogLayout.createSequentialGroup_0().addContainerGap_0().addComponent_1($this.titleJLabel).addGap_3(20, 20, 20).addGroup_1($timeIntervalActionJDialogLayout.createParallelGroup_1([GroupLayout]::Alignment.BASELINE).addComponent_1($this.jLabel2).addComponent_4($this.timeIntervalJTextField, [GroupLayout]::PREFERRED_SIZE, [GroupLayout]::DEFAULT_SIZE, [GroupLayout]::PREFERRED_SIZE)).addGap_3(15, 15, 15).addComponent_1($this.okJButton).addContainerGap_0()))
        $this.setMinimumSize_1([Dimension]::new().jinit_Dimension_2(100, 0))
        $this.timeIntervalActionJButton.setText_1('Edit')
        $this.timeIntervalActionJButton.addActionListener_1([TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_2]::new().jinit_TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_2_1($this))
        $this.jLabel1.setText_1('Time Interval:')
        $layout = [GroupLayout]::new().jinit_GroupLayout_1($this)
        $this.setLayout_1($layout)
        $layout.setHorizontalGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGroup_1($layout.createSequentialGroup_0().addComponent_1($this.jLabel1).addPreferredGap_3([LayoutStyle]::ComponentPlacement.RELATED, [GroupLayout]::DEFAULT_SIZE, [JShort]::MAX_VALUE).addComponent_1($this.timeIntervalActionJButton)))
        $layout.setVerticalGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.BASELINE).addComponent_1($this.jLabel1).addComponent_1($this.timeIntervalActionJButton)))
    }
    [void] okJButtonActionPerformed_1($evt) {
        $this.update_0()
        $this.getTimeIntervalActionJDialog_0().setVisible_1($false)
    }
    [void] timeIntervalActionJButtonActionPerformed_1($evt) {
        $this.getTimeIntervalActionJDialog_0().setVisible_1($true)
    }
}

class TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_1 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_1() {
    }
        [object] jinit_TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_1_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_1()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.okJButtonActionPerformed_1($evt)
        }
}

class TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_2 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_2() {
    }
        [object] jinit_TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_2_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_2()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.timeIntervalActionJButtonActionPerformed_1($evt)
        }
}


