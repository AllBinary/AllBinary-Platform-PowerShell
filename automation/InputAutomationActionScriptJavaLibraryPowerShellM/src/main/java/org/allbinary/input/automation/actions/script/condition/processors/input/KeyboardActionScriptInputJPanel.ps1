# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script.condition.processors.input

class KeyboardActionScriptInputJPanel : JPanel {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $keyActionScriptInputInterface = $null
    [object] $addKeyJLabel = $null
    [object] $delayBetweenJLabel = $null
    [object] $delayJTextField = $null
    [object] $holdTimeJLabel = $null
    [object] $inputAutomationTypeJComboBox = $null
    [object] $inputTypeJLabel = $null
    [object] $jLabel1 = $null
    [object] $jPanel1 = $null
    [object] $keyActionJButton = $null
    [object] $keyActionJDialog = $null
    [object] $keyIntegerJComboBox = $null
    [object] $keyNameJComboBox = $null
    [object] $normalJRadioButton = $null
    [object] $okJButton = $null
    [object] $pressJRadioButton = $null
    [object] $releaseJRadioButton = $null
    [object] $sequenceJRadioButton = $null
    [object] $simultaneousJRadioButton = $null
    [object] $testJLabel = $null
    [object] $textJTextField = $null
    [object] $timeJTextField = $null
    [object] $titleJLabel = $null

    [void] initFields_KeyboardActionScriptInputJPanel() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_KeyboardActionScriptInputJPanel_1($keyActionScriptInputInterface_l) {
        $this.jinit_JPanel_0()
        $this.initFields_KeyboardActionScriptInputJPanel()
        $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.CONSTRUCTOR)
        $this.initComponents_0()
        $this.keyActionScriptInputInterface = $keyActionScriptInputInterface_l
        $defaultComboBoxModel = [DefaultComboBoxModel]::new().jinit_DefaultComboBoxModel_0()
        $defaultComboBoxModel.addElement_1([TempInputRobotNames]::DX_NAME)
        $defaultComboBoxModel.addElement_1([InputRobot]::NAME)
        $this.inputAutomationTypeJComboBox.setModel_1($defaultComboBoxModel)
        $this.keyNameJComboBox.setModel_1([KeyNameDefaultComboBoxModelFactory]::getInstance_0())
        $this.keyIntegerJComboBox.setModel_1([KeyCharDefaultComboBoxModelFactory]::getInstance_0())
        if ($this.keyActionScriptInputInterface.isNormal_0()) {
            $this.normalJRadioButton.setSelected_1($true)
            $this.pressJRadioButton.setSelected_1($false)
            $this.releaseJRadioButton.setSelected_1($false)
        } elseif ($this.keyActionScriptInputInterface.isPress_0()) {
            $this.normalJRadioButton.setSelected_1($false)
            $this.pressJRadioButton.setSelected_1($true)
            $this.releaseJRadioButton.setSelected_1($false)
        } elseif ($this.keyActionScriptInputInterface.isRelease_0()) {
            $this.normalJRadioButton.setSelected_1($false)
            $this.pressJRadioButton.setSelected_1($false)
            $this.releaseJRadioButton.setSelected_1($true)
        }
        $this.set_0()
        return $this
    }
    [void] set_0() {
        $inputTypeComboBoxModel = $this.inputAutomationTypeJComboBox.getModel_0()
        $inputTypeComboBoxModel.setSelectedItem_1($this.keyActionScriptInputInterface.getInputRobotInterface_0().getName_0())
        $this.textJTextField.setText_1($this.keyActionScriptInputInterface.getText_0())
        $this.delayJTextField.setText_1([JInteger]::toString_1($this.keyActionScriptInputInterface.getDelayBetweenKeys_0()))
        $this.timeJTextField.setText_1([JInteger]::toString_1($this.keyActionScriptInputInterface.getTime_0()))
        $this.keyActionScriptInputInterface.log_0()
    }
    [void] updateInputType_0() {
        $comboBoxModel = $this.inputAutomationTypeJComboBox.getModel_0()
        $selectedItem = $comboBoxModel.getSelectedItem_0()
        if ((-not [StringValidationUtil]::getInstance_0().isEmpty_1($selectedItem))) {
            $this.keyActionScriptInputInterface.setInputRobotInterface_1([InputRobotFactory]::getInstance_0().get_1($selectedItem))
        }
    }
    [object] getSelectedKey_0() {
        $comboBoxModel = $this.keyNameJComboBox.getModel_0()
        $selectedItem = $comboBoxModel.getSelectedItem_0()
        if ((-not [StringValidationUtil]::getInstance_0().isEmpty_1($selectedItem))) {
            return [KeySingletonFactory]::getHashtable_0().get_1($selectedItem)
        }
        return $null
        return $null
    }
    [void] updateKeys_0() {
        $text = $this.textJTextField.getText_0()
        $this.keyActionScriptInputInterface.setText_1($text)
    }
    [void] update_0() {
        $this.updateInputType_0()
        $this.updateKeys_0()
        $this.keyActionScriptInputInterface.setTime_1([JInteger]::valueOf_1($this.timeJTextField.getText_0()).intValue_0())
        $this.keyActionScriptInputInterface.log_0()
    }
    [object] getKeyActionJDialog_0() {
        return $this.keyActionJDialog
        return $null
    }
    [void] setKeyActionJDialog_1($keyActionJDialog_l) {
        $this.keyActionJDialog = $keyActionJDialog_l
    }
    [void] initComponents_0() {
        $this.keyActionJDialog = [JDialog]::new().jinit_JDialog_0()
        $this.titleJLabel = [JLabel]::new().jinit_JLabel_0()
        $this.addKeyJLabel = [JLabel]::new().jinit_JLabel_0()
        $this.keyNameJComboBox = [JComboBox]::new().jinit_JComboBox_0()
        $this.timeJTextField = [JTextField]::new().jinit_JTextField_0()
        $this.holdTimeJLabel = [JLabel]::new().jinit_JLabel_0()
        $this.inputAutomationTypeJComboBox = [JComboBox]::new().jinit_JComboBox_0()
        $this.inputTypeJLabel = [JLabel]::new().jinit_JLabel_0()
        $this.delayJTextField = [JTextField]::new().jinit_JTextField_0()
        $this.delayBetweenJLabel = [JLabel]::new().jinit_JLabel_0()
        $this.testJLabel = [JLabel]::new().jinit_JLabel_0()
        $this.textJTextField = [JTextField]::new().jinit_JTextField_0()
        $this.pressJRadioButton = [JRadioButton]::new().jinit_JRadioButton_0()
        $this.releaseJRadioButton = [JRadioButton]::new().jinit_JRadioButton_0()
        $this.normalJRadioButton = [JRadioButton]::new().jinit_JRadioButton_0()
        $this.simultaneousJRadioButton = [JRadioButton]::new().jinit_JRadioButton_0()
        $this.sequenceJRadioButton = [JRadioButton]::new().jinit_JRadioButton_0()
        $this.jPanel1 = [JPanel]::new().jinit_JPanel_0()
        $this.okJButton = [JButton]::new().jinit_JButton_0()
        $this.keyIntegerJComboBox = [JComboBox]::new().jinit_JComboBox_0()
        $this.keyActionJButton = [JButton]::new().jinit_JButton_0()
        $this.jLabel1 = [JLabel]::new().jinit_JLabel_0()
        $this.keyActionJDialog.setMinimumSize_1([Dimension]::new().jinit_Dimension_2(255, 280))
        $this.titleJLabel.setHorizontalAlignment_1([SwingConstants]::CENTER)
        $this.titleJLabel.setText_1('Keyboard Input Options')
        $this.addKeyJLabel.setText_1('Add Key:')
        $this.keyNameJComboBox.addActionListener_1([KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_1]::new().jinit_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_1_1($this))
        $this.timeJTextField.setText_1([CommonPhoneStrings]::getInstance_0().ZERO)
        $this.holdTimeJLabel.setText_1('Hold Time (ms):')
        $this.inputTypeJLabel.setText_1('Input Type:')
        $this.delayJTextField.setText_1([CommonPhoneStrings]::getInstance_0().ZERO)
        $this.delayBetweenJLabel.setText_1('Delay Between Keys (ms):')
        $this.testJLabel.setText_1('Text:')
        $this.textJTextField.setText_1([CommonPhoneStrings]::getInstance_0().ZERO)
        $this.pressJRadioButton.setText_1('Press')
        $this.pressJRadioButton.setBorder_1([BorderFactory]::createEmptyBorder_4(0, 0, 0, 0))
        $this.pressJRadioButton.setMargin_1([Insets]::new().jinit_Insets_4(0, 0, 0, 0))
        $this.pressJRadioButton.addActionListener_1([KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_2]::new().jinit_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_2_1($this))
        $this.releaseJRadioButton.setText_1('Release')
        $this.releaseJRadioButton.setBorder_1([BorderFactory]::createEmptyBorder_4(0, 0, 0, 0))
        $this.releaseJRadioButton.setMargin_1([Insets]::new().jinit_Insets_4(0, 0, 0, 0))
        $this.releaseJRadioButton.addActionListener_1([KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_3]::new().jinit_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_3_1($this))
        $this.normalJRadioButton.setSelected_1($true)
        $this.normalJRadioButton.setText_1('Normal')
        $this.normalJRadioButton.setBorder_1([BorderFactory]::createEmptyBorder_4(0, 0, 0, 0))
        $this.normalJRadioButton.setMargin_1([Insets]::new().jinit_Insets_4(0, 0, 0, 0))
        $this.normalJRadioButton.addActionListener_1([KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_4]::new().jinit_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_4_1($this))
        $this.simultaneousJRadioButton.setSelected_1($true)
        $this.simultaneousJRadioButton.setText_1('Simultaneous')
        $this.simultaneousJRadioButton.setBorder_1([BorderFactory]::createEmptyBorder_4(0, 0, 0, 0))
        $this.simultaneousJRadioButton.setMargin_1([Insets]::new().jinit_Insets_4(0, 0, 0, 0))
        $this.simultaneousJRadioButton.addActionListener_1([KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_5]::new().jinit_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_5_1($this))
        $this.sequenceJRadioButton.setText_1('Sequence')
        $this.sequenceJRadioButton.setBorder_1([BorderFactory]::createEmptyBorder_4(0, 0, 0, 0))
        $this.sequenceJRadioButton.setMargin_1([Insets]::new().jinit_Insets_4(0, 0, 0, 0))
        $this.sequenceJRadioButton.addActionListener_1([KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_6]::new().jinit_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_6_1($this))
        $this.okJButton.setText_1('OK')
        $this.okJButton.setHorizontalTextPosition_1([SwingConstants]::CENTER)
        $this.okJButton.addActionListener_1([KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_7]::new().jinit_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_7_1($this))
        $this.jPanel1.add_1($this.okJButton)
        $this.keyIntegerJComboBox.addActionListener_1([KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_8]::new().jinit_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_8_1($this))
        $keyActionJDialogLayout = [GroupLayout]::new().jinit_GroupLayout_1($this.keyActionJDialog.getContentPane_0())
        $this.keyActionJDialog.getContentPane_0().setLayout_1($keyActionJDialogLayout)
        $keyActionJDialogLayout.setHorizontalGroup_1($keyActionJDialogLayout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGroup_1($keyActionJDialogLayout.createSequentialGroup_0().addContainerGap_0().addGroup_1($keyActionJDialogLayout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGroup_1($keyActionJDialogLayout.createSequentialGroup_0().addGroup_1($keyActionJDialogLayout.createParallelGroup_2([GroupLayout]::Alignment.LEADING, $false).addComponent_4($this.addKeyJLabel, [GroupLayout]::DEFAULT_SIZE, [GroupLayout]::DEFAULT_SIZE, [JShort]::MAX_VALUE).addComponent_4($this.inputTypeJLabel, [GroupLayout]::DEFAULT_SIZE, [GroupLayout]::DEFAULT_SIZE, [JShort]::MAX_VALUE)).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addGroup_1($keyActionJDialogLayout.createParallelGroup_1([GroupLayout]::Alignment.TRAILING).addComponent_4($this.inputAutomationTypeJComboBox, 0, 148, [JShort]::MAX_VALUE).addComponent_5($this.textJTextField, [GroupLayout]::Alignment.LEADING, [GroupLayout]::DEFAULT_SIZE, 148, [JShort]::MAX_VALUE).addGroup_1($keyActionJDialogLayout.createSequentialGroup_0().addComponent_4($this.keyNameJComboBox, 0, 101, [JShort]::MAX_VALUE).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addComponent_4($this.keyIntegerJComboBox, [GroupLayout]::PREFERRED_SIZE, 41, [GroupLayout]::PREFERRED_SIZE)))).addComponent_4($this.testJLabel, [GroupLayout]::PREFERRED_SIZE, 60, [GroupLayout]::PREFERRED_SIZE).addGroup_1($keyActionJDialogLayout.createSequentialGroup_0().addComponent_1($this.normalJRadioButton).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addComponent_1($this.pressJRadioButton).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addComponent_1($this.releaseJRadioButton).addPreferredGap_3([LayoutStyle]::ComponentPlacement.RELATED, 48, [GroupLayout]::PREFERRED_SIZE)).addGroup_2([GroupLayout]::Alignment.TRAILING, $keyActionJDialogLayout.createSequentialGroup_0().addComponent_1($this.holdTimeJLabel).addGap_3(22, 22, 22).addComponent_4($this.timeJTextField, [GroupLayout]::DEFAULT_SIZE, 113, [JShort]::MAX_VALUE)).addGroup_1($keyActionJDialogLayout.createSequentialGroup_0().addComponent_1($this.delayBetweenJLabel).addPreferredGap_3([LayoutStyle]::ComponentPlacement.RELATED, 15, [JShort]::MAX_VALUE).addComponent_4($this.delayJTextField, [GroupLayout]::PREFERRED_SIZE, 68, [GroupLayout]::PREFERRED_SIZE)).addGroup_1($keyActionJDialogLayout.createSequentialGroup_0().addComponent_1($this.simultaneousJRadioButton).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addComponent_1($this.sequenceJRadioButton))).addContainerGap_0()).addComponent_5($this.titleJLabel, [GroupLayout]::Alignment.TRAILING, [GroupLayout]::DEFAULT_SIZE, 229, [JShort]::MAX_VALUE).addComponent_4($this.jPanel1, [GroupLayout]::DEFAULT_SIZE, 229, [JShort]::MAX_VALUE))
        $keyActionJDialogLayout.setVerticalGroup_1($keyActionJDialogLayout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGroup_1($keyActionJDialogLayout.createSequentialGroup_0().addComponent_1($this.titleJLabel).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addGroup_1($keyActionJDialogLayout.createParallelGroup_1([GroupLayout]::Alignment.BASELINE).addComponent_1($this.inputTypeJLabel).addComponent_4($this.inputAutomationTypeJComboBox, [GroupLayout]::PREFERRED_SIZE, [GroupLayout]::DEFAULT_SIZE, [GroupLayout]::PREFERRED_SIZE)).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addGroup_1($keyActionJDialogLayout.createParallelGroup_1([GroupLayout]::Alignment.BASELINE).addComponent_1($this.addKeyJLabel).addComponent_4($this.keyIntegerJComboBox, [GroupLayout]::PREFERRED_SIZE, [GroupLayout]::DEFAULT_SIZE, [GroupLayout]::PREFERRED_SIZE).addComponent_4($this.keyNameJComboBox, [GroupLayout]::PREFERRED_SIZE, [GroupLayout]::DEFAULT_SIZE, [GroupLayout]::PREFERRED_SIZE)).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addGroup_1($keyActionJDialogLayout.createParallelGroup_1([GroupLayout]::Alignment.BASELINE).addComponent_1($this.testJLabel).addComponent_4($this.textJTextField, [GroupLayout]::PREFERRED_SIZE, [GroupLayout]::DEFAULT_SIZE, [GroupLayout]::PREFERRED_SIZE)).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addGroup_1($keyActionJDialogLayout.createParallelGroup_1([GroupLayout]::Alignment.BASELINE).addComponent_1($this.pressJRadioButton).addComponent_1($this.normalJRadioButton).addComponent_1($this.releaseJRadioButton)).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addGroup_1($keyActionJDialogLayout.createParallelGroup_1([GroupLayout]::Alignment.BASELINE).addComponent_1($this.holdTimeJLabel).addComponent_4($this.timeJTextField, [GroupLayout]::PREFERRED_SIZE, [GroupLayout]::DEFAULT_SIZE, [GroupLayout]::PREFERRED_SIZE)).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addGroup_1($keyActionJDialogLayout.createParallelGroup_1([GroupLayout]::Alignment.BASELINE).addComponent_1($this.delayBetweenJLabel).addComponent_4($this.delayJTextField, [GroupLayout]::PREFERRED_SIZE, [GroupLayout]::DEFAULT_SIZE, [GroupLayout]::PREFERRED_SIZE)).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addGroup_1($keyActionJDialogLayout.createParallelGroup_1([GroupLayout]::Alignment.BASELINE).addComponent_1($this.simultaneousJRadioButton).addComponent_1($this.sequenceJRadioButton)).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addComponent_4($this.jPanel1, [GroupLayout]::PREFERRED_SIZE, [GroupLayout]::DEFAULT_SIZE, [GroupLayout]::PREFERRED_SIZE).addContainerGap_0()))
        $this.setMinimumSize_1([Dimension]::new().jinit_Dimension_2(100, 0))
        $this.keyActionJButton.setText_1('Edit')
        $this.keyActionJButton.addActionListener_1([KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_9]::new().jinit_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_9_1($this))
        $this.jLabel1.setText_1('Key:')
        $layout = [GroupLayout]::new().jinit_GroupLayout_1($this)
        $this.setLayout_1($layout)
        $layout.setHorizontalGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGroup_1($layout.createSequentialGroup_0().addComponent_1($this.jLabel1).addPreferredGap_3([LayoutStyle]::ComponentPlacement.RELATED, 49, [JShort]::MAX_VALUE).addComponent_1($this.keyActionJButton)))
        $layout.setVerticalGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.BASELINE).addComponent_1($this.jLabel1).addComponent_1($this.keyActionJButton)))
    }
    [void] prependText_1($integer) {
        if ((-not [JR]::isNull($integer))) {
            $newKey = (('&#' + $integer.toString_0()) + ';')
            $this.textJTextField.setText_1(($newKey + $this.textJTextField.getText_0()))
        }
    }
    [void] keyIntegerJComboBoxActionPerformed_1($evt) {
        $this.keyIntegerJComboBox.getSelectedIndex_0()
        $this.keyNameJComboBox.setSelectedIndex_1($this.keyIntegerJComboBox.getSelectedIndex_0())
    }
    [void] sequenceJRadioButtonActionPerformed_1($evt) {
        if ($this.sequenceJRadioButton.isSelected_0()) {
            $this.delayJTextField.setText_1([CommonPhoneStrings]::getInstance_0().ONE)
            $this.simultaneousJRadioButton.setSelected_1($false)
        }
    }
    [void] simultaneousJRadioButtonActionPerformed_1($evt) {
        if ($this.simultaneousJRadioButton.isSelected_0()) {
            $this.delayJTextField.setText_1([CommonPhoneStrings]::getInstance_0().ZERO)
            $this.sequenceJRadioButton.setSelected_1($false)
        }
    }
    [void] keyNameJComboBoxActionPerformed_1($evt) {
        $integer = $this.getSelectedKey_0()
        $this.prependText_1($integer)
        $this.keyIntegerJComboBox.setSelectedIndex_1($this.keyNameJComboBox.getSelectedIndex_0())
    }
    [void] okJButtonActionPerformed_1($evt) {
        try {
            $this.update_0()
            $this.getKeyActionJDialog_0().setVisible_1($false)
        } catch {
            $jcaughtN78980 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN78980, [Exception])) {
                $e = $jcaughtN78980
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'okButtonActionPerformed', $e)
            } else {
                throw $jcaughtN78980
            }
        }
    }
    [void] keyActionJButtonActionPerformed_1($evt) {
        $this.getKeyActionJDialog_0().setVisible_1($true)
    }
    [void] normalJRadioButtonActionPerformed_1($evt) {
        if ($this.normalJRadioButton.isSelected_0()) {
            $this.keyActionScriptInputInterface.setNormal_0()
            $this.pressJRadioButton.setSelected_1($false)
            $this.releaseJRadioButton.setSelected_1($false)
        }
    }
    [void] releaseJRadioButtonActionPerformed_1($evt) {
        if ($this.releaseJRadioButton.isSelected_0()) {
            $this.keyActionScriptInputInterface.setRelease_1($true)
            $this.keyActionScriptInputInterface.setPress_1($false)
            $this.pressJRadioButton.setSelected_1($false)
            $this.normalJRadioButton.setSelected_1($false)
        }
    }
    [void] pressJRadioButtonActionPerformed_1($evt) {
        if ($this.pressJRadioButton.isSelected_0()) {
            $this.keyActionScriptInputInterface.setPress_1($true)
            $this.keyActionScriptInputInterface.setRelease_1($false)
            $this.releaseJRadioButton.setSelected_1($false)
            $this.normalJRadioButton.setSelected_1($false)
        }
    }
}

class KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_1 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_1() {
    }
        [object] jinit_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_1_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_1()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.keyNameJComboBoxActionPerformed_1($evt)
        }
}

class KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_2 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_2() {
    }
        [object] jinit_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_2_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_2()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.pressJRadioButtonActionPerformed_1($evt)
        }
}

class KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_3 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_3() {
    }
        [object] jinit_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_3_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_3()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.releaseJRadioButtonActionPerformed_1($evt)
        }
}

class KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_4 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_4() {
    }
        [object] jinit_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_4_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_4()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.normalJRadioButtonActionPerformed_1($evt)
        }
}

class KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_5 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_5() {
    }
        [object] jinit_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_5_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_5()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.simultaneousJRadioButtonActionPerformed_1($evt)
        }
}

class KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_6 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_6() {
    }
        [object] jinit_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_6_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_6()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.sequenceJRadioButtonActionPerformed_1($evt)
        }
}

class KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_7 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_7() {
    }
        [object] jinit_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_7_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_7()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.okJButtonActionPerformed_1($evt)
        }
}

class KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_8 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_8() {
    }
        [object] jinit_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_8_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_8()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.keyIntegerJComboBoxActionPerformed_1($evt)
        }
}

class KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_9 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_9() {
    }
        [object] jinit_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_9_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_9()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.keyActionJButtonActionPerformed_1($evt)
        }
}


