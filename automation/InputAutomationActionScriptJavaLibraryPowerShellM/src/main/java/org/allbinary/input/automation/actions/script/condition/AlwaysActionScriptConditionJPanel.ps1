# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script.condition

class AlwaysActionScriptConditionJPanel : JPanel {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $alwaysActionScriptConditionInterface = $null
    [object] $alwaysActionJButton = $null
    [object] $alwaysActionJDialog = $null
    [object] $alwaysJComboBox = $null
    [object] $jLabel1 = $null
    [object] $jLabel2 = $null
    [object] $okJButton = $null
    [object] $titleJLabel = $null

    [void] initFields_AlwaysActionScriptConditionJPanel() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_AlwaysActionScriptConditionJPanel_1($alwaysActionScriptConditionInterface_l) {
        $this.jinit_JPanel_0()
        $this.initFields_AlwaysActionScriptConditionJPanel()
        $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.CONSTRUCTOR)
        $this.initComponents_0()
        $this.alwaysActionScriptConditionInterface = $alwaysActionScriptConditionInterface_l
        $this.set_0()
        return $this
    }
    [void] set_0() {
        if ($this.alwaysActionScriptConditionInterface.isIsOn_0()) {
            $this.alwaysJComboBox.setSelectedIndex_1(0)
        } else {
            $this.alwaysJComboBox.setSelectedIndex_1(1)
        }
        $this.alwaysActionScriptConditionInterface.log_0()
    }
    [void] update_0() {
        if (([JR]::eq($this.alwaysJComboBox.getSelectedIndex_0(), 0))) {
            $this.alwaysActionScriptConditionInterface.setIsOn_1($true)
        } else {
            $this.alwaysActionScriptConditionInterface.setIsOn_1($false)
        }
        $this.alwaysActionScriptConditionInterface.log_0()
    }
    [object] getAlwaysActionJDialog_0() {
        return $this.alwaysActionJDialog
        return $null
    }
    [void] setAlwaysActionJDialog_1($alwaysActionJDialog_l) {
        $this.alwaysActionJDialog = $alwaysActionJDialog_l
    }
    [void] initComponents_0() {
        $this.alwaysActionJDialog = [JDialog]::new().jinit_JDialog_0()
        $this.titleJLabel = [JLabel]::new().jinit_JLabel_0()
        $this.okJButton = [JButton]::new().jinit_JButton_0()
        $this.jLabel2 = [JLabel]::new().jinit_JLabel_0()
        $this.alwaysJComboBox = [JComboBox]::new().jinit_JComboBox_0()
        $this.alwaysActionJButton = [JButton]::new().jinit_JButton_0()
        $this.jLabel1 = [JLabel]::new().jinit_JLabel_0()
        $this.alwaysActionJDialog.setMinimumSize_1([Dimension]::new().jinit_Dimension_2(250, 150))
        $this.titleJLabel.setText_1('Always Condition Options')
        $this.okJButton.setText_1('OK')
        $this.okJButton.addActionListener_1([AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_1]::new().jinit_AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_1_1($this))
        $this.jLabel2.setText_1('On:')
        $this.alwaysJComboBox.setModel_1([DefaultComboBoxModel]::new().jinit_DefaultComboBoxModel_1([object[]]@('true', 'false')))
        $alwaysActionJDialogLayout = [GroupLayout]::new().jinit_GroupLayout_1($this.alwaysActionJDialog.getContentPane_0())
        $this.alwaysActionJDialog.getContentPane_0().setLayout_1($alwaysActionJDialogLayout)
        $alwaysActionJDialogLayout.setHorizontalGroup_1($alwaysActionJDialogLayout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGroup_1($alwaysActionJDialogLayout.createSequentialGroup_0().addGroup_1($alwaysActionJDialogLayout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGroup_1($alwaysActionJDialogLayout.createSequentialGroup_0().addGap_3(47, 47, 47).addGroup_1($alwaysActionJDialogLayout.createParallelGroup_2([GroupLayout]::Alignment.LEADING, $false).addGroup_2([GroupLayout]::Alignment.TRAILING, $alwaysActionJDialogLayout.createSequentialGroup_0().addComponent_1($this.jLabel2).addPreferredGap_3([LayoutStyle]::ComponentPlacement.RELATED, [GroupLayout]::DEFAULT_SIZE, [JShort]::MAX_VALUE).addComponent_4($this.alwaysJComboBox, [GroupLayout]::PREFERRED_SIZE, [GroupLayout]::DEFAULT_SIZE, [GroupLayout]::PREFERRED_SIZE)).addComponent_1($this.titleJLabel))).addGroup_1($alwaysActionJDialogLayout.createSequentialGroup_0().addGap_3(79, 79, 79).addComponent_1($this.okJButton))).addContainerGap_2(45, [JShort]::MAX_VALUE)))
        $alwaysActionJDialogLayout.setVerticalGroup_1($alwaysActionJDialogLayout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGroup_1($alwaysActionJDialogLayout.createSequentialGroup_0().addContainerGap_0().addComponent_1($this.titleJLabel).addGap_3(20, 20, 20).addGroup_1($alwaysActionJDialogLayout.createParallelGroup_1([GroupLayout]::Alignment.BASELINE).addComponent_4($this.alwaysJComboBox, [GroupLayout]::PREFERRED_SIZE, [GroupLayout]::DEFAULT_SIZE, [GroupLayout]::PREFERRED_SIZE).addComponent_1($this.jLabel2)).addGap_3(15, 15, 15).addComponent_1($this.okJButton).addContainerGap_0()))
        $this.setMinimumSize_1([Dimension]::new().jinit_Dimension_2(100, 0))
        $this.alwaysActionJButton.setText_1('Edit')
        $this.alwaysActionJButton.addActionListener_1([AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_2]::new().jinit_AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_2_1($this))
        $this.jLabel1.setText_1('Always:')
        $layout = [GroupLayout]::new().jinit_GroupLayout_1($this)
        $this.setLayout_1($layout)
        $layout.setHorizontalGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGroup_1($layout.createSequentialGroup_0().addComponent_1($this.jLabel1).addPreferredGap_3([LayoutStyle]::ComponentPlacement.RELATED, 33, [JShort]::MAX_VALUE).addComponent_1($this.alwaysActionJButton)))
        $layout.setVerticalGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.BASELINE).addComponent_1($this.jLabel1).addComponent_1($this.alwaysActionJButton)))
    }
    [void] okJButtonActionPerformed_1($evt) {
        $this.update_0()
        $this.getAlwaysActionJDialog_0().setVisible_1($false)
    }
    [void] alwaysActionJButtonActionPerformed_1($evt) {
        $this.getAlwaysActionJDialog_0().setVisible_1($true)
    }
}

class AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_1 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_1() {
    }
        [object] jinit_AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_1_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_1()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.okJButtonActionPerformed_1($evt)
        }
}

class AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_2 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_2() {
    }
        [object] jinit_AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_2_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_2()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.alwaysActionJButtonActionPerformed_1($evt)
        }
}


