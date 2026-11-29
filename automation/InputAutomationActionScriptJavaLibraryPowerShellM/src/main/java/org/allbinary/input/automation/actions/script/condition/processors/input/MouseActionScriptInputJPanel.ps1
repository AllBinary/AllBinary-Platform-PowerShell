# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script.condition.processors.input

class MouseActionScriptInputJPanel : JPanel {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $mouseActionScriptInputInterface = $null
    [object] $button1JCheckBox = $null
    [object] $button2JCheckBox = $null
    [object] $inputAutomationTypeJComboBox = $null
    [object] $inputTypeJLabel = $null
    [object] $jLabel1 = $null
    [object] $jLabel2 = $null
    [object] $jLabel3 = $null
    [object] $jLabel4 = $null
    [object] $jLabel5 = $null
    [object] $jLabel6 = $null
    [object] $mouseActionJButton = $null
    [object] $mouseActionJDialog = $null
    [object] $mouseDelayJTextField = $null
    [object] $mouseXJTextField = $null
    [object] $mouseYJTextField = $null
    [object] $okJButton = $null
    [object] $titleJLabel = $null

    [void] initFields_MouseActionScriptInputJPanel() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_MouseActionScriptInputJPanel_1($mouseActionScriptInputInterface_l) {
        $this.jinit_JPanel_0()
        $this.initFields_MouseActionScriptInputJPanel()
        $this.logUtil.putF_3(([CommonLabels]::getInstance_0().START + [JR]::str($mouseActionScriptInputInterface_l)), $this, $this.commonStrings.CONSTRUCTOR)
        $this.initComponents_0()
        $this.mouseActionScriptInputInterface = $mouseActionScriptInputInterface_l
        $defaultComboBoxModel = [DefaultComboBoxModel]::new().jinit_DefaultComboBoxModel_0()
        $defaultComboBoxModel.addElement_1([TempInputRobotNames]::LOW_NAME)
        $defaultComboBoxModel.addElement_1([TempInputRobotNames]::SYS_NAME)
        $defaultComboBoxModel.addElement_1([InputRobot]::NAME)
        $this.inputAutomationTypeJComboBox.setModel_1($defaultComboBoxModel)
        $this.set_0()
        return $this
    }
    [void] set_0() {
        $inputTypeComboBoxModel = $this.inputAutomationTypeJComboBox.getModel_0()
        $inputTypeComboBoxModel.setSelectedItem_1($this.mouseActionScriptInputInterface.getInputRobotInterface_0().getName_0())
        if ((-not [JR]::eq((($this.mouseActionScriptInputInterface.getButtonClicks_0() -band [InputEvent]::BUTTON1_MASK)), 0))) {
            $this.button1JCheckBox.setSelected_1($true)
        } else {
            $this.button1JCheckBox.setSelected_1($false)
        }
        if ((-not [JR]::eq((($this.mouseActionScriptInputInterface.getButtonClicks_0() -band [InputEvent]::BUTTON2_MASK)), 0))) {
            $this.button2JCheckBox.setSelected_1($true)
        } else {
            $this.button2JCheckBox.setSelected_1($false)
        }
        $this.mouseDelayJTextField.setText_1([JInteger]::toString_1($this.mouseActionScriptInputInterface.getTime_0()))
        $this.mouseXJTextField.setText_1([JInteger]::toString_1($this.mouseActionScriptInputInterface.getPoint_0().x))
        $this.mouseYJTextField.setText_1([JInteger]::toString_1($this.mouseActionScriptInputInterface.getPoint_0().y))
        $this.mouseActionScriptInputInterface.log_0()
    }
    [void] updateInputType_0() {
        $comboBoxModel = $this.inputAutomationTypeJComboBox.getModel_0()
        $selectedItem = $comboBoxModel.getSelectedItem_0()
        if ((-not [StringValidationUtil]::getInstance_0().isEmpty_1($selectedItem))) {
            $this.mouseActionScriptInputInterface.setInputRobotInterface_1([InputRobotFactory]::getInstance_0().get_1($selectedItem))
        }
    }
    [void] update_0() {
        $this.updateInputType_0()
        $this.mouseActionScriptInputInterface.setTime_1([JInteger]::valueOf_1($this.mouseDelayJTextField.getText_0()))
        $this.logUtil.putF_3(('Button State: ' + [JR]::str($this.mouseActionScriptInputInterface.getButtonClicks_0())), $this, 'update')
        if ($this.button1JCheckBox.isSelected_0()) {
            if (([JR]::eq((($this.mouseActionScriptInputInterface.getButtonClicks_0() -band [InputEvent]::BUTTON1_MASK)), 0))) {
                $this.mouseActionScriptInputInterface.setButtonClicks_1(($this.mouseActionScriptInputInterface.getButtonClicks_0() -bor [InputEvent]::BUTTON1_MASK))
                $this.logUtil.putF_3(('Button 1 Selected: ' + [JR]::str($this.mouseActionScriptInputInterface.getButtonClicks_0())), $this, 'update')
            }
        } else {
            if ((-not [JR]::eq((($this.mouseActionScriptInputInterface.getButtonClicks_0() -band [InputEvent]::BUTTON1_MASK)), 0))) {
                $this.mouseActionScriptInputInterface.setButtonClicks_1(($this.mouseActionScriptInputInterface.getButtonClicks_0() -bxor [InputEvent]::BUTTON1_MASK))
                $this.logUtil.putF_3(('Button 1 Deselected: ' + [JR]::str($this.mouseActionScriptInputInterface.getButtonClicks_0())), $this, 'update')
            }
        }
        if ($this.button2JCheckBox.isSelected_0()) {
            if (([JR]::eq((($this.mouseActionScriptInputInterface.getButtonClicks_0() -band [InputEvent]::BUTTON2_MASK)), 0))) {
                $this.mouseActionScriptInputInterface.setButtonClicks_1(($this.mouseActionScriptInputInterface.getButtonClicks_0() -bor [InputEvent]::BUTTON2_MASK))
                $this.logUtil.putF_3(('Button 2 Selected: ' + [JR]::str($this.mouseActionScriptInputInterface.getButtonClicks_0())), $this, 'update')
            }
        } else {
            if ((-not [JR]::eq((($this.mouseActionScriptInputInterface.getButtonClicks_0() -band [InputEvent]::BUTTON2_MASK)), 0))) {
                $this.mouseActionScriptInputInterface.setButtonClicks_1(($this.mouseActionScriptInputInterface.getButtonClicks_0() -bxor [InputEvent]::BUTTON2_MASK))
                $this.logUtil.putF_3(('Button 2 Deselected: ' + [JR]::str($this.mouseActionScriptInputInterface.getButtonClicks_0())), $this, 'update')
            }
        }
        $mouseXString = $this.mouseXJTextField.getText_0()
        if (((-not [StringValidationUtil]::getInstance_0().isEmpty_1($mouseXString)) -and [StringValidationUtil]::getInstance_0().isNumber_1($mouseXString))) {
            $this.mouseActionScriptInputInterface.getPoint_0().x = [JInteger]::parseInt_1($mouseXString)
        }
        $mouseYString = $this.mouseYJTextField.getText_0()
        if (((-not [StringValidationUtil]::getInstance_0().isEmpty_1($mouseYString)) -and [StringValidationUtil]::getInstance_0().isNumber_1($mouseYString))) {
            $this.mouseActionScriptInputInterface.getPoint_0().y = [JInteger]::parseInt_1($mouseYString)
        }
        $this.mouseActionScriptInputInterface.log_0()
    }
    [object] getMouseActionJDialog_0() {
        return $this.mouseActionJDialog
        return $null
    }
    [void] setMouseActionJDialog_1($mouseActionJDialog_l) {
        $this.mouseActionJDialog = $mouseActionJDialog_l
    }
    [void] initComponents_0() {
        $this.mouseActionJDialog = [JDialog]::new().jinit_JDialog_0()
        $this.titleJLabel = [JLabel]::new().jinit_JLabel_0()
        $this.okJButton = [JButton]::new().jinit_JButton_0()
        $this.jLabel2 = [JLabel]::new().jinit_JLabel_0()
        $this.jLabel3 = [JLabel]::new().jinit_JLabel_0()
        $this.button1JCheckBox = [JCheckBox]::new().jinit_JCheckBox_0()
        $this.button2JCheckBox = [JCheckBox]::new().jinit_JCheckBox_0()
        $this.jLabel4 = [JLabel]::new().jinit_JLabel_0()
        $this.mouseXJTextField = [JTextField]::new().jinit_JTextField_0()
        $this.jLabel5 = [JLabel]::new().jinit_JLabel_0()
        $this.mouseYJTextField = [JTextField]::new().jinit_JTextField_0()
        $this.inputTypeJLabel = [JLabel]::new().jinit_JLabel_0()
        $this.inputAutomationTypeJComboBox = [JComboBox]::new().jinit_JComboBox_0()
        $this.jLabel6 = [JLabel]::new().jinit_JLabel_0()
        $this.mouseDelayJTextField = [JTextField]::new().jinit_JTextField_0()
        $this.mouseActionJButton = [JButton]::new().jinit_JButton_0()
        $this.jLabel1 = [JLabel]::new().jinit_JLabel_0()
        $this.mouseActionJDialog.setMinimumSize_1([Dimension]::new().jinit_Dimension_2(275, 185))
        $this.titleJLabel.setText_1('Mouse Input Options')
        $this.okJButton.setText_1('OK')
        $this.okJButton.addActionListener_1([MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_1]::new().jinit_MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_1_1($this))
        $this.jLabel2.setText_1('Buttons:')
        $this.jLabel3.setText_1('Move To:')
        $this.button1JCheckBox.setText_1([CommonPhoneStrings]::getInstance_0().ONE)
        $this.button1JCheckBox.setBorder_1([BorderFactory]::createEmptyBorder_4(0, 0, 0, 0))
        $this.button1JCheckBox.setMargin_1([Insets]::new().jinit_Insets_4(0, 0, 0, 0))
        $this.button2JCheckBox.setText_1([CommonPhoneStrings]::getInstance_0().TWO)
        $this.button2JCheckBox.setBorder_1([BorderFactory]::createEmptyBorder_4(0, 0, 0, 0))
        $this.button2JCheckBox.setMargin_1([Insets]::new().jinit_Insets_4(0, 0, 0, 0))
        $this.button2JCheckBox.addActionListener_1([MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_2]::new().jinit_MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_2_1($this))
        $this.jLabel4.setText_1('x:')
        $this.mouseXJTextField.setText_1([CommonPhoneStrings]::getInstance_0().ZERO)
        $this.jLabel5.setText_1('y:')
        $this.mouseYJTextField.setText_1([CommonPhoneStrings]::getInstance_0().ZERO)
        $this.inputTypeJLabel.setText_1('Input Type:')
        $this.jLabel6.setText_1('Delay:')
        $this.mouseDelayJTextField.setText_1('100')
        $mouseActionJDialogLayout = [GroupLayout]::new().jinit_GroupLayout_1($this.mouseActionJDialog.getContentPane_0())
        $this.mouseActionJDialog.getContentPane_0().setLayout_1($mouseActionJDialogLayout)
        $mouseActionJDialogLayout.setHorizontalGroup_1($mouseActionJDialogLayout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGroup_1($mouseActionJDialogLayout.createSequentialGroup_0().addContainerGap_0().addGroup_1($mouseActionJDialogLayout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addComponent_1($this.inputTypeJLabel).addGroup_2([GroupLayout]::Alignment.TRAILING, $mouseActionJDialogLayout.createSequentialGroup_0().addGroup_1($mouseActionJDialogLayout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGroup_2([GroupLayout]::Alignment.TRAILING, $mouseActionJDialogLayout.createSequentialGroup_0().addComponent_1($this.jLabel2).addGap_3(25, 25, 25)).addGroup_1($mouseActionJDialogLayout.createSequentialGroup_0().addGroup_1($mouseActionJDialogLayout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addComponent_1($this.jLabel3).addComponent_1($this.jLabel6)).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED))).addGroup_1($mouseActionJDialogLayout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addComponent_5($this.mouseDelayJTextField, [GroupLayout]::Alignment.TRAILING, [GroupLayout]::DEFAULT_SIZE, 154, [JShort]::MAX_VALUE).addGroup_1($mouseActionJDialogLayout.createSequentialGroup_0().addComponent_1($this.titleJLabel).addGap_3(45, 45, 45)).addGroup_2([GroupLayout]::Alignment.TRAILING, $mouseActionJDialogLayout.createSequentialGroup_0().addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addComponent_4($this.inputAutomationTypeJComboBox, 0, 154, [JShort]::MAX_VALUE)).addGroup_1($mouseActionJDialogLayout.createSequentialGroup_0().addComponent_1($this.button1JCheckBox).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addComponent_1($this.button2JCheckBox)).addGroup_1($mouseActionJDialogLayout.createSequentialGroup_0().addGroup_1($mouseActionJDialogLayout.createParallelGroup_1([GroupLayout]::Alignment.TRAILING).addGroup_1($mouseActionJDialogLayout.createSequentialGroup_0().addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addComponent_1($this.okJButton)).addGroup_1($mouseActionJDialogLayout.createSequentialGroup_0().addComponent_1($this.jLabel4).addPreferredGap_3([LayoutStyle]::ComponentPlacement.RELATED, 5, [JShort]::MAX_VALUE).addComponent_4($this.mouseXJTextField, [GroupLayout]::PREFERRED_SIZE, 59, [GroupLayout]::PREFERRED_SIZE))).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addComponent_1($this.jLabel5).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addComponent_4($this.mouseYJTextField, [GroupLayout]::DEFAULT_SIZE, 62, [JShort]::MAX_VALUE))))).addContainerGap_0()))
        $mouseActionJDialogLayout.setVerticalGroup_1($mouseActionJDialogLayout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGroup_1($mouseActionJDialogLayout.createSequentialGroup_0().addComponent_1($this.titleJLabel).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addGroup_1($mouseActionJDialogLayout.createParallelGroup_1([GroupLayout]::Alignment.BASELINE).addComponent_1($this.inputTypeJLabel).addComponent_4($this.inputAutomationTypeJComboBox, [GroupLayout]::PREFERRED_SIZE, [GroupLayout]::DEFAULT_SIZE, [GroupLayout]::PREFERRED_SIZE)).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addGroup_1($mouseActionJDialogLayout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addComponent_4($this.jLabel2, [GroupLayout]::PREFERRED_SIZE, 15, [GroupLayout]::PREFERRED_SIZE).addGroup_1($mouseActionJDialogLayout.createParallelGroup_1([GroupLayout]::Alignment.BASELINE).addComponent_1($this.button1JCheckBox).addComponent_1($this.button2JCheckBox))).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addGroup_1($mouseActionJDialogLayout.createParallelGroup_1([GroupLayout]::Alignment.BASELINE).addComponent_1($this.jLabel6).addComponent_4($this.mouseDelayJTextField, [GroupLayout]::PREFERRED_SIZE, [GroupLayout]::DEFAULT_SIZE, [GroupLayout]::PREFERRED_SIZE)).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addGroup_1($mouseActionJDialogLayout.createParallelGroup_1([GroupLayout]::Alignment.BASELINE).addComponent_1($this.jLabel3).addComponent_1($this.jLabel4).addComponent_1($this.jLabel5).addComponent_4($this.mouseYJTextField, [GroupLayout]::PREFERRED_SIZE, [GroupLayout]::DEFAULT_SIZE, [GroupLayout]::PREFERRED_SIZE).addComponent_4($this.mouseXJTextField, [GroupLayout]::PREFERRED_SIZE, [GroupLayout]::DEFAULT_SIZE, [GroupLayout]::PREFERRED_SIZE)).addPreferredGap_3([LayoutStyle]::ComponentPlacement.RELATED, [GroupLayout]::DEFAULT_SIZE, [JShort]::MAX_VALUE).addComponent_1($this.okJButton).addContainerGap_0()))
        $this.setMinimumSize_1([Dimension]::new().jinit_Dimension_2(100, 0))
        $this.mouseActionJButton.setText_1('Edit')
        $this.mouseActionJButton.addActionListener_1([MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_3]::new().jinit_MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_3_1($this))
        $this.jLabel1.setText_1('Mouse:')
        $layout = [GroupLayout]::new().jinit_GroupLayout_1($this)
        $this.setLayout_1($layout)
        $layout.setHorizontalGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGroup_1($layout.createSequentialGroup_0().addComponent_1($this.jLabel1).addPreferredGap_3([LayoutStyle]::ComponentPlacement.RELATED, 36, [JShort]::MAX_VALUE).addComponent_1($this.mouseActionJButton)))
        $layout.setVerticalGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.BASELINE).addComponent_1($this.jLabel1).addComponent_1($this.mouseActionJButton)))
    }
    [void] button2JCheckBoxActionPerformed_1($evt) {
    }
    [void] okJButtonActionPerformed_1($evt) {
        try {
            $this.update_0()
            $this.getMouseActionJDialog_0().setVisible_1($false)
        } catch {
            $jcaughtN77491 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN77491, [Exception])) {
                $e = $jcaughtN77491
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'okButtonActionPerformed', $e)
            } else {
                throw $jcaughtN77491
            }
        }
    }
    [void] mouseActionJButtonActionPerformed_1($evt) {
        $this.getMouseActionJDialog_0().setVisible_1($true)
    }
}

class MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_1 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_1() {
    }
        [object] jinit_MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_1_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_1()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.okJButtonActionPerformed_1($evt)
        }
}

class MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_2 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_2() {
    }
        [object] jinit_MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_2_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_2()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.button2JCheckBoxActionPerformed_1($evt)
        }
}

class MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_3 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_3() {
    }
        [object] jinit_MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_3_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_3()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.mouseActionJButtonActionPerformed_1($evt)
        }
}


