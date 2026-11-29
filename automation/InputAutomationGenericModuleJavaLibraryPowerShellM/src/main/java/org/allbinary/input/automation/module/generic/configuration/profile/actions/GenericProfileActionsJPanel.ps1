# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.generic.configuration.profile.actions

class GenericProfileActionsJPanel : JPanel {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $genericProfileActions = $null
    [object] $genericProfileActionJPanel = $null
    [object] $blankGenericProfileActionJPanel = $null
    [object] $deleteActionJButton = $null
    [object] $genericProfileActionsJList = $null
    [object] $genericProfileActionsJPanel = $null
    [object] $genericProfileActionsJScrollPane = $null
    [object] $newActionJButton = $null
    [object] $newProfileActionJDialog = $null
    [object] $newProfileActionJLabel = $null
    [object] $newProfileActionJTextField = $null
    [object] $okNewProfileActionJButton = $null
    [object] $saveJButton = $null

    [void] initFields_GenericProfileActionsJPanel() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_GenericProfileActionsJPanel_0() {
        $this.jinit_JPanel_0()
        $this.initFields_GenericProfileActionsJPanel()
        $this.initComponents_0()
        return $this
    }
    [void] initComponents_0() {
        $this.newProfileActionJDialog = [JDialog]::new().jinit_JDialog_0()
        $this.newProfileActionJLabel = [JLabel]::new().jinit_JLabel_0()
        $this.okNewProfileActionJButton = [JButton]::new().jinit_JButton_0()
        $this.newProfileActionJTextField = [JTextField]::new().jinit_JTextField_0()
        $this.genericProfileActionsJPanel = [JPanel]::new().jinit_JPanel_0()
        $this.genericProfileActionsJScrollPane = [JScrollPane]::new().jinit_JScrollPane_0()
        $this.genericProfileActionsJList = [JList]::new().jinit_JList_0()
        $this.newActionJButton = [JButton]::new().jinit_JButton_0()
        $this.deleteActionJButton = [JButton]::new().jinit_JButton_0()
        $this.saveJButton = [JButton]::new().jinit_JButton_0()
        $this.blankGenericProfileActionJPanel = [JPanel]::new().jinit_JPanel_0()
        $this.newProfileActionJDialog.setMinimumSize_1([Dimension]::new().jinit_Dimension_2(250, 150))
        $this.newProfileActionJDialog.setResizable_1($false)
        $this.newProfileActionJLabel.setText_1('New Action Name')
        $this.okNewProfileActionJButton.setText_1('Ok')
        $this.okNewProfileActionJButton.addActionListener_1([GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_1]::new().jinit_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_1_1($this))
        $newProfileActionJDialogLayout = [GroupLayout]::new().jinit_GroupLayout_1($this.newProfileActionJDialog.getContentPane_0())
        $this.newProfileActionJDialog.getContentPane_0().setLayout_1($newProfileActionJDialogLayout)
        $newProfileActionJDialogLayout.setHorizontalGroup_1($newProfileActionJDialogLayout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGroup_1($newProfileActionJDialogLayout.createSequentialGroup_0().addGroup_1($newProfileActionJDialogLayout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGroup_1($newProfileActionJDialogLayout.createSequentialGroup_0().addGap_3(93, 93, 93).addComponent_1($this.okNewProfileActionJButton)).addGroup_1($newProfileActionJDialogLayout.createSequentialGroup_0().addGap_3(75, 75, 75).addComponent_1($this.newProfileActionJLabel)).addGroup_1($newProfileActionJDialogLayout.createSequentialGroup_0().addGap_3(29, 29, 29).addComponent_4($this.newProfileActionJTextField, [GroupLayout]::PREFERRED_SIZE, 178, [GroupLayout]::PREFERRED_SIZE))).addContainerGap_2(34, [JShort]::MAX_VALUE)))
        $newProfileActionJDialogLayout.setVerticalGroup_1($newProfileActionJDialogLayout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGroup_2([GroupLayout]::Alignment.TRAILING, $newProfileActionJDialogLayout.createSequentialGroup_0().addContainerGap_0().addComponent_1($this.newProfileActionJLabel).addGap_3(21, 21, 21).addComponent_4($this.newProfileActionJTextField, [GroupLayout]::PREFERRED_SIZE, [GroupLayout]::DEFAULT_SIZE, [GroupLayout]::PREFERRED_SIZE).addPreferredGap_3([LayoutStyle]::ComponentPlacement.RELATED, 20, [JShort]::MAX_VALUE).addComponent_1($this.okNewProfileActionJButton).addContainerGap_0()))
        $this.genericProfileActionsJPanel.setPreferredSize_1([Dimension]::new().jinit_Dimension_2(10000, 10000))
        $this.genericProfileActionsJList.addListSelectionListener_1([GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_2]::new().jinit_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_2_1($this))
        $this.genericProfileActionsJScrollPane.setViewportView_1($this.genericProfileActionsJList)
        $this.newActionJButton.setText_1('New')
        $this.newActionJButton.addActionListener_1([GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_3]::new().jinit_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_3_1($this))
        $this.deleteActionJButton.setText_1('Delete')
        $this.deleteActionJButton.addActionListener_1([GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_4]::new().jinit_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_4_1($this))
        $this.saveJButton.setText_1('Save')
        $this.saveJButton.addActionListener_1([GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_5]::new().jinit_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_5_1($this))
        $this.blankGenericProfileActionJPanel.setMinimumSize_1([Dimension]::new().jinit_Dimension_2(500, 300))
        $blankGenericProfileActionJPanelLayout = [GroupLayout]::new().jinit_GroupLayout_1($this.blankGenericProfileActionJPanel)
        $this.blankGenericProfileActionJPanel.setLayout_1($blankGenericProfileActionJPanelLayout)
        $blankGenericProfileActionJPanelLayout.setHorizontalGroup_1($blankGenericProfileActionJPanelLayout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGap_3(0, 500, [JShort]::MAX_VALUE))
        $blankGenericProfileActionJPanelLayout.setVerticalGroup_1($blankGenericProfileActionJPanelLayout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGap_3(0, 296, [JShort]::MAX_VALUE))
        $genericProfileActionsJPanelLayout = [GroupLayout]::new().jinit_GroupLayout_1($this.genericProfileActionsJPanel)
        $this.genericProfileActionsJPanel.setLayout_1($genericProfileActionsJPanelLayout)
        $genericProfileActionsJPanelLayout.setHorizontalGroup_1($genericProfileActionsJPanelLayout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGroup_1($genericProfileActionsJPanelLayout.createSequentialGroup_0().addComponent_4($this.genericProfileActionsJScrollPane, [GroupLayout]::PREFERRED_SIZE, 95, [GroupLayout]::PREFERRED_SIZE).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addComponent_4($this.blankGenericProfileActionJPanel, [GroupLayout]::DEFAULT_SIZE, [GroupLayout]::DEFAULT_SIZE, [JShort]::MAX_VALUE)).addGroup_1($genericProfileActionsJPanelLayout.createSequentialGroup_0().addComponent_1($this.newActionJButton).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addComponent_1($this.deleteActionJButton).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addComponent_1($this.saveJButton).addContainerGap_0()))
        $genericProfileActionsJPanelLayout.setVerticalGroup_1($genericProfileActionsJPanelLayout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGroup_1($genericProfileActionsJPanelLayout.createSequentialGroup_0().addGroup_1($genericProfileActionsJPanelLayout.createParallelGroup_1([GroupLayout]::Alignment.BASELINE).addComponent_1($this.newActionJButton).addComponent_1($this.deleteActionJButton).addComponent_1($this.saveJButton)).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addGroup_1($genericProfileActionsJPanelLayout.createParallelGroup_2([GroupLayout]::Alignment.LEADING, $false).addComponent_4($this.blankGenericProfileActionJPanel, 0, 296, [JShort]::MAX_VALUE).addComponent_4($this.genericProfileActionsJScrollPane, [GroupLayout]::DEFAULT_SIZE, 296, [JShort]::MAX_VALUE)).addContainerGap_2([GroupLayout]::DEFAULT_SIZE, [JShort]::MAX_VALUE)))
        $layout = [GroupLayout]::new().jinit_GroupLayout_1($this)
        $this.setLayout_1($layout)
        $layout.setHorizontalGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGroup_1($layout.createSequentialGroup_0().addComponent_4($this.genericProfileActionsJPanel, [GroupLayout]::PREFERRED_SIZE, 596, [GroupLayout]::PREFERRED_SIZE).addContainerGap_2([GroupLayout]::DEFAULT_SIZE, [JShort]::MAX_VALUE)))
        $layout.setVerticalGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addComponent_4($this.genericProfileActionsJPanel, [GroupLayout]::PREFERRED_SIZE, 336, [GroupLayout]::PREFERRED_SIZE))
    }
    [void] setModel_0() {
        $defaultListModelHelper = $this.getGenericProfileActions_0().getDefaultListModelHelper_0()
        if (($defaultListModelHelper.getListModel_0().getSize_0() -gt 0)) {
            $this.genericProfileActionsJList.setModel_1($defaultListModelHelper.getListModel_0())
        }
    }
    [void] saveJButtonActionPerformed_1($evt) {
        try {
            $this.getGenericProfileActions_0().save_0()
        } catch {
            $jcaughtN73799 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN73799, [Exception])) {
                $e = $jcaughtN73799
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'saveJButtonActionPerformed', $e)
            } else {
                throw $jcaughtN73799
            }
        }
    }
    [void] updateProfileActionUI_1($profileActionNameString) {
        $this.blankGenericProfileActionJPanel.removeAll_0()
        if ((-not [JR]::isNull($profileActionNameString))) {
            $genericProfileAction = $this.getGenericProfileActions_0().getAction_1($profileActionNameString)
            $this.setGenericProfileActionJPanel_1([GenericProfileActionJPanel]::new().jinit_GenericProfileActionJPanel_0())
            $this.getGenericProfileActionJPanel_0().setGenericProfileAction_1($genericProfileAction)
            $this.getGenericProfileActionJPanel_0().updateProfileActionUI_0()
            $layout = $this.blankGenericProfileActionJPanel.getLayout_0()
            $layout.setHorizontalGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGap_3(0, 395, [JShort]::MAX_VALUE).addComponent_4($this.getGenericProfileActionJPanel_0(), [GroupLayout]::PREFERRED_SIZE, [GroupLayout]::DEFAULT_SIZE, [GroupLayout]::PREFERRED_SIZE))
            $layout.setVerticalGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGap_3(0, 256, [JShort]::MAX_VALUE).addComponent_4($this.getGenericProfileActionJPanel_0(), [GroupLayout]::PREFERRED_SIZE, [GroupLayout]::DEFAULT_SIZE, [GroupLayout]::PREFERRED_SIZE))
            $this.logUtil.putF_3('Setting Configuration Profile Actions JPanel', $this, 'genericProfileActionsJListValueChanged')
        }
    }
    [void] genericProfileActionsJListValueChanged_1($evt) {
        try {
            $profileActionNameString = $this.genericProfileActionsJList.getSelectedValue_0()
            $this.updateProfileActionUI_1($profileActionNameString)
        } catch {
            $jcaughtN74667 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN74667, [Exception])) {
                $e = $jcaughtN74667
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'genericProfileActionsJListValueChanged', $e)
            } else {
                throw $jcaughtN74667
            }
        }
    }
    [void] okNewProfileActionJButtonActionPerformed_1($evt) {
        try {
            $newActionName = $this.newProfileActionJTextField.getText_0()
            $this.getGenericProfileActions_0().add_1($newActionName)
            $this.setModel_0()
            $this.genericProfileActionsJList.setSelectedValue_2($newActionName, $true)
            $this.newProfileActionJDialog.setVisible_1($false)
            $this.updateProfileActionUI_1($newActionName)
        } catch {
            $jcaughtN74916 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN74916, [Exception])) {
                $e = $jcaughtN74916
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'okNewProfileActionJButtonActionPerformed', $e)
            } else {
                throw $jcaughtN74916
            }
        }
    }
    [void] deleteActionJButtonActionPerformed_1($evt) {
        try {
            $anyType = $this.genericProfileActionsJList.getSelectedValues_0()
            $index = 0
            for (; ($index -lt $anyType.Length); $index++) {
                $nextSelectedValueString = $anyType[$index]
                $this.getGenericProfileActions_0().remove_1($nextSelectedValueString)
            }
            $this.selectFirstElement_0()
        } catch {
            $jcaughtN75274 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN75274, [Exception])) {
                $e = $jcaughtN75274
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'deleteActionJButtonActionPerformed', $e)
            } else {
                throw $jcaughtN75274
            }
        }
    }
    [void] selectFirstElement_0() {
        $this.setModel_0()
        if (($this.genericProfileActionsJList.getModel_0().getSize_0() -gt 0)) {
            $this.genericProfileActionsJList.setSelectedValue_2($this.genericProfileActionsJList.getModel_0().getElementAt_1(0), $true)
            $this.updateProfileActionUI_1($this.genericProfileActionsJList.getModel_0().getElementAt_1(0))
        } else {
            $this.blankGenericProfileActionJPanel.removeAll_0()
            $this.blankGenericProfileActionJPanel.repaint_0()
        }
    }
    [object] getGenericProfileActionJPanel_0() {
        return $this.genericProfileActionJPanel
        return $null
    }
    [void] setGenericProfileActionJPanel_1($genericProfileActionJPanel_l) {
        $this.genericProfileActionJPanel = $genericProfileActionJPanel_l
    }
    [object] getGenericProfileActions_0() {
        return $this.genericProfileActions
        return $null
    }
    [void] setGenericProfileActions_1($genericProfileActions_l) {
        $this.genericProfileActions = $genericProfileActions_l
    }
    [void] newActionJButtonActionPerformed_1($evt) {
        $this.newProfileActionJDialog.setVisible_1($true)
    }
}

class GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_1 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_1() {
    }
        [object] jinit_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_1_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_1()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.okNewProfileActionJButtonActionPerformed_1($evt)
        }
}

class GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_2 : JObject {
    static [string] $jinterfaces = ' ListSelectionListener '
    [object] $jouter = $null

    [void] initFields_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_2() {
    }
        [object] jinit_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_2_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_2()
            $this.jouter = $jouter_l
            return $this
        }
        [void] valueChanged_1($evt) {
            $this.jouter.genericProfileActionsJListValueChanged_1($evt)
        }
}

class GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_3 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_3() {
    }
        [object] jinit_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_3_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_3()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.newActionJButtonActionPerformed_1($evt)
        }
}

class GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_4 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_4() {
    }
        [object] jinit_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_4_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_4()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.deleteActionJButtonActionPerformed_1($evt)
        }
}

class GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_5 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_5() {
    }
        [object] jinit_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_5_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_5()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.saveJButtonActionPerformed_1($evt)
        }
}


