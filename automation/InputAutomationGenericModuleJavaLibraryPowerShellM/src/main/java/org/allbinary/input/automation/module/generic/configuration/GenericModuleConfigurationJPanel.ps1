# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.generic.configuration

class GenericModuleConfigurationJPanel : JPanel {
    static [string] $jinterfaces = ' GenericModuleConfigurationInterface '
    [object] $logUtil = $null
    [object] $stringUtil = $null
    [object] $commonStrings = $null
    [object] $genericProfiles = $null
    [object] $selectedGenericProfile = $null
    [object] $blankGenericProfileActionsJPanel = $null
    [object] $buttonGroup2 = $null
    [object] $captureComparisonJCheckBox = $null
    [object] $captureMotionAnalysisJCheckBox = $null
    [object] $deleteProfileJButton = $null
    [object] $genericJTabbedPane = $null
    [object] $genericProfilesJList = $null
    [object] $genericProfilesJPanel = $null
    [object] $genericProfilesJScrollPane = $null
    [object] $jLabel1 = $null
    [object] $jLabel2 = $null
    [object] $jLabel3 = $null
    [object] $jPanel1 = $null
    [object] $newProfileJButton = $null
    [object] $newProfileJDialog = $null
    [object] $newProfileNameJLabel = $null
    [object] $newProfileNameJTextField = $null
    [object] $okNewProfileJButton = $null
    [object] $savedCaptureJRadioButton = $null
    [object] $screenCaptureJRadioButton = $null

    [void] initFields_GenericModuleConfigurationJPanel() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.stringUtil = [StringUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_GenericModuleConfigurationJPanel_0() {
        $this.jinit_JPanel_0()
        $this.initFields_GenericModuleConfigurationJPanel()
        $this.initComponents_0()
        $this.setGenericProfiles_1([GenericProfiles]::new().jinit_GenericProfiles_1([GenericProfiles]::DEFAULT_FILE))
        $this.selectFirstElement_0()
        return $this
    }
    [void] initComponents_0() {
        $this.newProfileJDialog = [JDialog]::new().jinit_JDialog_0()
        $this.okNewProfileJButton = [JButton]::new().jinit_JButton_0()
        $this.newProfileNameJLabel = [JLabel]::new().jinit_JLabel_0()
        $this.newProfileNameJTextField = [JTextField]::new().jinit_JTextField_0()
        $this.buttonGroup2 = [ButtonGroup]::new().jinit_ButtonGroup_0()
        $this.genericJTabbedPane = [JTabbedPane]::new().jinit_JTabbedPane_0()
        $this.genericProfilesJPanel = [JPanel]::new().jinit_JPanel_0()
        $this.genericProfilesJScrollPane = [JScrollPane]::new().jinit_JScrollPane_0()
        $this.genericProfilesJList = [JList]::new().jinit_JList_0()
        $this.newProfileJButton = [JButton]::new().jinit_JButton_0()
        $this.deleteProfileJButton = [JButton]::new().jinit_JButton_0()
        $this.jPanel1 = [JPanel]::new().jinit_JPanel_0()
        $this.screenCaptureJRadioButton = [JRadioButton]::new().jinit_JRadioButton_0()
        $this.jLabel1 = [JLabel]::new().jinit_JLabel_0()
        $this.jLabel2 = [JLabel]::new().jinit_JLabel_0()
        $this.savedCaptureJRadioButton = [JRadioButton]::new().jinit_JRadioButton_0()
        $this.captureMotionAnalysisJCheckBox = [JCheckBox]::new().jinit_JCheckBox_0()
        $this.captureComparisonJCheckBox = [JCheckBox]::new().jinit_JCheckBox_0()
        $this.jLabel3 = [JLabel]::new().jinit_JLabel_0()
        $this.blankGenericProfileActionsJPanel = [JPanel]::new().jinit_JPanel_0()
        $this.newProfileJDialog.setMinimumSize_1([Dimension]::new().jinit_Dimension_2(250, 150))
        $this.newProfileJDialog.setResizable_1($false)
        $this.okNewProfileJButton.setText_1('Ok')
        $this.okNewProfileJButton.addActionListener_1([GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_1]::new().jinit_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_1_1($this))
        $this.newProfileNameJLabel.setText_1('New Profile Name')
        $newProfileJDialogLayout = [GroupLayout]::new().jinit_GroupLayout_1($this.newProfileJDialog.getContentPane_0())
        $this.newProfileJDialog.getContentPane_0().setLayout_1($newProfileJDialogLayout)
        $newProfileJDialogLayout.setHorizontalGroup_1($newProfileJDialogLayout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGroup_1($newProfileJDialogLayout.createSequentialGroup_0().addGroup_1($newProfileJDialogLayout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGroup_1($newProfileJDialogLayout.createSequentialGroup_0().addGap_3(80, 80, 80).addComponent_1($this.newProfileNameJLabel)).addGroup_1($newProfileJDialogLayout.createSequentialGroup_0().addGap_3(30, 30, 30).addComponent_4($this.newProfileNameJTextField, [GroupLayout]::PREFERRED_SIZE, 180, [GroupLayout]::PREFERRED_SIZE)).addGroup_1($newProfileJDialogLayout.createSequentialGroup_0().addGap_3(100, 100, 100).addComponent_1($this.okNewProfileJButton))).addContainerGap_2(35, [JShort]::MAX_VALUE)))
        $newProfileJDialogLayout.setVerticalGroup_1($newProfileJDialogLayout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGroup_1($newProfileJDialogLayout.createSequentialGroup_0().addGap_3(10, 10, 10).addComponent_1($this.newProfileNameJLabel).addGap_3(16, 16, 16).addComponent_4($this.newProfileNameJTextField, [GroupLayout]::PREFERRED_SIZE, [GroupLayout]::DEFAULT_SIZE, [GroupLayout]::PREFERRED_SIZE).addGap_3(20, 20, 20).addComponent_1($this.okNewProfileJButton)))
        $this.setLayout_1([GridLayout]::new().jinit_GridLayout_2(1, 0))
        $this.setMinimumSize_1([Dimension]::new().jinit_Dimension_2(400, 300))
        $this.setPreferredSize_1([Dimension]::new().jinit_Dimension_2(700, 700))
        $this.genericJTabbedPane.setToolTipText_1($this.stringUtil.EMPTY_STRING)
        $this.genericJTabbedPane.setMinimumSize_1([Dimension]::new().jinit_Dimension_2(800, 600))
        $this.genericProfilesJPanel.setMinimumSize_1([Dimension]::new().jinit_Dimension_2(400, 300))
        $this.genericProfilesJPanel.setPreferredSize_1([Dimension]::new().jinit_Dimension_2(0, 0))
        $this.genericProfilesJList.addListSelectionListener_1([GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_2]::new().jinit_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_2_1($this))
        $this.genericProfilesJScrollPane.setViewportView_1($this.genericProfilesJList)
        $this.newProfileJButton.setText_1('New')
        $this.newProfileJButton.setToolTipText_1('Creates a new profile')
        $this.newProfileJButton.addActionListener_1([GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_3]::new().jinit_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_3_1($this))
        $this.deleteProfileJButton.setText_1('Delete')
        $this.deleteProfileJButton.setToolTipText_1('Deletes the selected profile')
        $this.deleteProfileJButton.addActionListener_1([GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_4]::new().jinit_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_4_1($this))
        $this.jPanel1.setPreferredSize_1([Dimension]::new().jinit_Dimension_2(1000, 100))
        $this.screenCaptureJRadioButton.setText_1('Screen Captures')
        $this.screenCaptureJRadioButton.setToolTipText_1('Records the screen into memory for logical processing')
        $this.screenCaptureJRadioButton.setBorder_1([BorderFactory]::createEmptyBorder_4(0, 0, 0, 0))
        $this.screenCaptureJRadioButton.setMargin_1([Insets]::new().jinit_Insets_4(0, 0, 0, 0))
        $this.screenCaptureJRadioButton.addActionListener_1([GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_5]::new().jinit_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_5_1($this))
        $this.jLabel1.setText_1('Profile Options')
        $this.jLabel2.setText_1('Process From:')
        $this.savedCaptureJRadioButton.setText_1('Saved Images')
        $this.savedCaptureJRadioButton.setToolTipText_1('Loads images from files for logical processing.  Usually for debugging your profile actions')
        $this.savedCaptureJRadioButton.setBorder_1([BorderFactory]::createEmptyBorder_4(0, 0, 0, 0))
        $this.savedCaptureJRadioButton.setMargin_1([Insets]::new().jinit_Insets_4(0, 0, 0, 0))
        $this.savedCaptureJRadioButton.addActionListener_1([GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_6]::new().jinit_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_6_1($this))
        $this.captureMotionAnalysisJCheckBox.setText_1('Motion Analysis')
        $this.captureMotionAnalysisJCheckBox.setToolTipText_1('Uses image comparison and contraints to locate moving objects')
        $this.captureMotionAnalysisJCheckBox.setBorder_1([BorderFactory]::createEmptyBorder_4(0, 0, 0, 0))
        $this.captureMotionAnalysisJCheckBox.setMargin_1([Insets]::new().jinit_Insets_4(0, 0, 0, 0))
        $this.captureMotionAnalysisJCheckBox.addActionListener_1([GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_7]::new().jinit_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_7_1($this))
        $this.captureComparisonJCheckBox.setText_1('Comparison')
        $this.captureComparisonJCheckBox.setToolTipText_1('Compares the last two input images for multi image logic')
        $this.captureComparisonJCheckBox.setBorder_1([BorderFactory]::createEmptyBorder_4(0, 0, 0, 0))
        $this.captureComparisonJCheckBox.setMargin_1([Insets]::new().jinit_Insets_4(0, 0, 0, 0))
        $this.captureComparisonJCheckBox.addActionListener_1([GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_8]::new().jinit_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_8_1($this))
        $this.jLabel3.setText_1('Image Processing:')
        $this.jLabel3.setToolTipText_1('Turns on/off various extended image processing')
        $jPanel1Layout = [GroupLayout]::new().jinit_GroupLayout_1($this.jPanel1)
        $this.jPanel1.setLayout_1($jPanel1Layout)
        $jPanel1Layout.setHorizontalGroup_1($jPanel1Layout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGroup_1($jPanel1Layout.createSequentialGroup_0().addGroup_1($jPanel1Layout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addComponent_1($this.screenCaptureJRadioButton).addComponent_1($this.jLabel1).addComponent_1($this.jLabel2).addComponent_1($this.savedCaptureJRadioButton).addComponent_1($this.captureMotionAnalysisJCheckBox).addComponent_1($this.captureComparisonJCheckBox).addComponent_1($this.jLabel3)).addContainerGap_2(22, [JShort]::MAX_VALUE)))
        $jPanel1Layout.setVerticalGroup_1($jPanel1Layout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGroup_1($jPanel1Layout.createSequentialGroup_0().addComponent_1($this.jLabel1).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addComponent_1($this.jLabel2).addGap_3(7, 7, 7).addComponent_1($this.screenCaptureJRadioButton).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addComponent_1($this.savedCaptureJRadioButton).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addComponent_1($this.jLabel3).addGap_3(7, 7, 7).addComponent_1($this.captureComparisonJCheckBox).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addComponent_1($this.captureMotionAnalysisJCheckBox).addContainerGap_2(106, [JShort]::MAX_VALUE)))
        $genericProfilesJPanelLayout = [GroupLayout]::new().jinit_GroupLayout_1($this.genericProfilesJPanel)
        $this.genericProfilesJPanel.setLayout_1($genericProfilesJPanelLayout)
        $genericProfilesJPanelLayout.setHorizontalGroup_1($genericProfilesJPanelLayout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGroup_1($genericProfilesJPanelLayout.createSequentialGroup_0().addGroup_1($genericProfilesJPanelLayout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGroup_1($genericProfilesJPanelLayout.createSequentialGroup_0().addComponent_1($this.newProfileJButton).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addComponent_1($this.deleteProfileJButton)).addGroup_1($genericProfilesJPanelLayout.createSequentialGroup_0().addComponent_4($this.genericProfilesJScrollPane, [GroupLayout]::PREFERRED_SIZE, [GroupLayout]::DEFAULT_SIZE, [GroupLayout]::PREFERRED_SIZE).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addComponent_4($this.jPanel1, [GroupLayout]::DEFAULT_SIZE, 119, [JShort]::MAX_VALUE))).addContainerGap_0()))
        $genericProfilesJPanelLayout.setVerticalGroup_1($genericProfilesJPanelLayout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGroup_1($genericProfilesJPanelLayout.createSequentialGroup_0().addGroup_1($genericProfilesJPanelLayout.createParallelGroup_1([GroupLayout]::Alignment.BASELINE).addComponent_1($this.newProfileJButton).addComponent_1($this.deleteProfileJButton)).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addGroup_1($genericProfilesJPanelLayout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addComponent_4($this.jPanel1, [GroupLayout]::DEFAULT_SIZE, 246, [JShort]::MAX_VALUE).addComponent_4($this.genericProfilesJScrollPane, [GroupLayout]::DEFAULT_SIZE, 246, [JShort]::MAX_VALUE))))
        $this.genericJTabbedPane.addTab_2('Profiles', $this.genericProfilesJPanel)
        $blankGenericProfileActionsJPanelLayout = [GroupLayout]::new().jinit_GroupLayout_1($this.blankGenericProfileActionsJPanel)
        $this.blankGenericProfileActionsJPanel.setLayout_1($blankGenericProfileActionsJPanelLayout)
        $blankGenericProfileActionsJPanelLayout.setHorizontalGroup_1($blankGenericProfileActionsJPanelLayout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGap_3(0, 395, [JShort]::MAX_VALUE))
        $blankGenericProfileActionsJPanelLayout.setVerticalGroup_1($blankGenericProfileActionsJPanelLayout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGap_3(0, 275, [JShort]::MAX_VALUE))
        $this.genericJTabbedPane.addTab_2('Actions', $this.blankGenericProfileActionsJPanel)
        $this.add_1($this.genericJTabbedPane)
    }
    [void] savedCaptureJRadioButtonActionPerformed_1($evt) {
        try {
            if ($this.savedCaptureJRadioButton.isSelected_0()) {
                $this.logUtil.putF_3('Selected', $this, 'savedCaptureJRadioButtonActionPerformed')
                $this.getSelectedGenericProfile_0().add_1([GenericProfileDataWorkerType]::SAVED_CAPTURE)
                $this.getSelectedGenericProfile_0().remove_1([GenericProfileDataWorkerType]::SCREEN_CAPTURE)
                $this.screenCaptureJRadioButton.setSelected_1($false)
                $this.getGenericProfiles_0().save_0()
            }
        } catch {
            $jcaughtN77198 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN77198, [Exception])) {
                $e = $jcaughtN77198
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'savedCaptureJRadioButtonActionPerformed', $e)
            } else {
                throw $jcaughtN77198
            }
        }
    }
    [void] screenCaptureJRadioButtonActionPerformed_1($evt) {
        try {
            if ($this.screenCaptureJRadioButton.isSelected_0()) {
                $this.logUtil.putF_3('Selected', $this, 'screenCaptureJRadioButtonActionPerformed')
                $this.getSelectedGenericProfile_0().add_1([GenericProfileDataWorkerType]::SCREEN_CAPTURE)
                $this.getSelectedGenericProfile_0().remove_1([GenericProfileDataWorkerType]::SAVED_CAPTURE)
                $this.savedCaptureJRadioButton.setSelected_1($false)
                $this.getGenericProfiles_0().save_0()
            }
        } catch {
            $jcaughtN77571 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN77571, [Exception])) {
                $e = $jcaughtN77571
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'screenCaptureJRadioButtonActionPerformed', $e)
            } else {
                throw $jcaughtN77571
            }
        }
    }
    [void] captureMotionAnalysisJCheckBoxActionPerformed_1($evt) {
        try {
            if ($this.captureMotionAnalysisJCheckBox.isSelected_0()) {
                $this.getSelectedGenericProfile_0().add_1([GenericProfileDataWorkerType]::MOTION)
            } else {
                $this.getSelectedGenericProfile_0().remove_1([GenericProfileDataWorkerType]::MOTION)
            }
            $this.getGenericProfiles_0().save_0()
        } catch {
            $jcaughtN77944 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN77944, [Exception])) {
                $e = $jcaughtN77944
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'captureComparisonJCheckBoxActionPerformed', $e)
            } else {
                throw $jcaughtN77944
            }
        }
    }
    [void] captureComparisonJCheckBoxActionPerformed_1($evt) {
        try {
            if ($this.captureComparisonJCheckBox.isSelected_0()) {
                $this.getSelectedGenericProfile_0().add_1([GenericProfileDataWorkerType]::COMPARISON)
            } else {
                $this.getSelectedGenericProfile_0().remove_1([GenericProfileDataWorkerType]::COMPARISON)
            }
            $this.getGenericProfiles_0().save_0()
        } catch {
            $jcaughtN78257 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN78257, [Exception])) {
                $e = $jcaughtN78257
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'captureComparisonJCheckBoxActionPerformed', $e)
            } else {
                throw $jcaughtN78257
            }
        }
    }
    [void] updateProfileUI_1($profileNameString) {
        $this.getBlankGenericProfileActionsJPanel_0().removeAll_0()
        if ((-not [JR]::isNull($profileNameString))) {
            $genericProfileActionsJPanel = [GenericProfileActionsJPanel]::new().jinit_GenericProfileActionsJPanel_0()
            $this.setSelectedGenericProfile_1($this.getGenericProfiles_0().get_1($profileNameString))
            $this.getSelectedGenericProfile_0().setGenericProfileActions_1([GenericProfileActions]::new().jinit_GenericProfileActions_2($genericProfileActionsJPanel, $profileNameString))
            $genericProfileActionsJPanel.setGenericProfileActions_1($this.getSelectedGenericProfile_0().getGenericProfileActions_0())
            $genericProfileActionsJPanel.selectFirstElement_0()
            $layout = $this.getBlankGenericProfileActionsJPanel_0().getLayout_0()
            $layout.setHorizontalGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGap_3(0, 395, [JShort]::MAX_VALUE).addComponent_4($genericProfileActionsJPanel, [GroupLayout]::PREFERRED_SIZE, [GroupLayout]::DEFAULT_SIZE, [GroupLayout]::PREFERRED_SIZE))
            $layout.setVerticalGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGap_3(0, 256, [JShort]::MAX_VALUE).addComponent_4($genericProfileActionsJPanel, [GroupLayout]::PREFERRED_SIZE, [GroupLayout]::DEFAULT_SIZE, [GroupLayout]::PREFERRED_SIZE))
            $this.updateProfileOptions_0()
            $this.logUtil.putF_3('Setting Configuration Profile JPanel', $this, 'updateProfileUI')
        } else {
            $this.logUtil.putF_3('Null Configuration Profile', $this, 'updateProfileUI')
        }
    }
    [void] selectFirstElement_0() {
        $this.genericProfilesJList.setModel_1($this.getGenericProfiles_0().getDefaultListModelHelper_0().getListModel_0())
        if (($this.genericProfilesJList.getModel_0().getSize_0() -gt 0)) {
            $this.genericProfilesJList.setSelectedValue_2($this.genericProfilesJList.getModel_0().getElementAt_1(0), $true)
            $this.updateProfileUI_1($this.genericProfilesJList.getModel_0().getElementAt_1(0))
        }
    }
    [void] updateProfileOptions_0() {
        $this.logUtil.putF_3($this.commonStrings.START, $this, 'updateProfileOptions')
        $genericProfile = $this.getSelectedGenericProfile_0()
        $vector = $genericProfile.getGenericProfileDataWorkerTypeVector_0()
        $this.screenCaptureJRadioButton.setSelected_1($false)
        $this.savedCaptureJRadioButton.setSelected_1($false)
        $this.captureComparisonJCheckBox.setSelected_1($false)
        $this.captureMotionAnalysisJCheckBox.setSelected_1($false)
        $size = $vector.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $genericProfileDataWorkerType = $vector.get_1($index)
            $this.logUtil.putF_3((($genericProfile.getName_0() + ' has GenericProfileDataWorkerType: ') + $genericProfileDataWorkerType.toString_0()), $this, 'updateProfileOptions')
            if (([JR]::eq($genericProfileDataWorkerType, [GenericProfileDataWorkerType]::SCREEN_CAPTURE))) {
                $this.logUtil.putF_3('Screen Capture Selected', $this, 'updateProfileOptions')
                $this.screenCaptureJRadioButton.setSelected_1($true)
            } elseif (([JR]::eq($genericProfileDataWorkerType, [GenericProfileDataWorkerType]::SAVED_CAPTURE))) {
                $this.logUtil.putF_3('Saved Capture Selected', $this, 'updateProfileOptions')
                $this.savedCaptureJRadioButton.setSelected_1($true)
            } elseif (([JR]::eq($genericProfileDataWorkerType, [GenericProfileDataWorkerType]::COMPARISON))) {
                $this.logUtil.putF_3('Checking Comparison Box', $this, 'updateProfileOptions')
                $this.captureComparisonJCheckBox.setSelected_1($true)
            } elseif (([JR]::eq($genericProfileDataWorkerType, [GenericProfileDataWorkerType]::MOTION))) {
                $this.logUtil.putF_3('Checking Motion Box', $this, 'updateProfileOptions')
                $this.captureMotionAnalysisJCheckBox.setSelected_1($true)
            }
        }
        if (((-not $this.screenCaptureJRadioButton.isSelected_0()) -and (-not $this.savedCaptureJRadioButton.isSelected_0()))) {
            $this.screenCaptureJRadioButton.setSelected_1($true)
            $this.getSelectedGenericProfile_0().add_1([GenericProfileDataWorkerType]::SCREEN_CAPTURE)
        }
        $this.logUtil.putF_3($this.commonStrings.END, $this, 'updateProfileOptions')
    }
    [object] getBlankGenericProfileActionsJPanel_0() {
        return $this.blankGenericProfileActionsJPanel
        return $null
    }
    [void] setBlankGenericProfileActionsJPanel_1($blankGenericProfileActionsJPanel_l) {
        $this.blankGenericProfileActionsJPanel = $blankGenericProfileActionsJPanel_l
    }
    [object] getGenericProfiles_0() {
        return $this.genericProfiles
        return $null
    }
    [void] setGenericProfiles_1($genericProfiles_l) {
        $this.genericProfiles = $genericProfiles_l
    }
    [object] getSelectedGenericProfile_0() {
        return $this.selectedGenericProfile
        return $null
    }
    [void] setSelectedGenericProfile_1($selectedGenericProfile_l) {
        $this.selectedGenericProfile = $selectedGenericProfile_l
    }
    [void] genericProfilesJListValueChanged_1($evt) {
        try {
            $profileNameString = $this.genericProfilesJList.getSelectedValue_0()
            $this.updateProfileUI_1($profileNameString)
        } catch {
            $jcaughtN81176 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN81176, [Exception])) {
                $e = $jcaughtN81176
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'genericProfilesJListValueChanged', $e)
            } else {
                throw $jcaughtN81176
            }
        }
    }
    [void] deleteProfileJButtonActionPerformed_1($evt) {
        try {
            $anyType = $this.genericProfilesJList.getSelectedValues_0()
            $index = 0
            for (; ($index -lt $anyType.Length); $index++) {
                $nextSelectedValueString = $anyType[$index]
                $this.getGenericProfiles_0().remove_1($nextSelectedValueString)
            }
            $this.selectFirstElement_0()
        } catch {
            $jcaughtN81425 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN81425, [Exception])) {
                $e = $jcaughtN81425
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'deleteProfileJButtonActionPerformed', $e)
            } else {
                throw $jcaughtN81425
            }
        }
    }
    [void] okNewProfileJButtonActionPerformed_1($evt) {
        try {
            $newProfileName = $this.newProfileNameJTextField.getText_0()
            $this.getGenericProfiles_0().add_1($newProfileName)
            $this.genericProfilesJList.setModel_1($this.getGenericProfiles_0().getDefaultListModelHelper_0().getListModel_0())
            $this.genericProfilesJList.setSelectedValue_2($newProfileName, $true)
            $this.newProfileJDialog.setVisible_1($false)
            $this.updateProfileUI_1($newProfileName)
        } catch {
            $jcaughtN81835 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN81835, [Exception])) {
                $e = $jcaughtN81835
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'okNewProfileJButtonActionPerformed', $e)
            } else {
                throw $jcaughtN81835
            }
        }
    }
    [void] newProfileJButtonActionPerformed_1($evt) {
        $this.newProfileJDialog.setVisible_1($true)
    }
}

class GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_1 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_1() {
    }
        [object] jinit_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_1_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_1()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.okNewProfileJButtonActionPerformed_1($evt)
        }
}

class GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_2 : JObject {
    static [string] $jinterfaces = ' ListSelectionListener '
    [object] $jouter = $null

    [void] initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_2() {
    }
        [object] jinit_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_2_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_2()
            $this.jouter = $jouter_l
            return $this
        }
        [void] valueChanged_1($evt) {
            $this.jouter.genericProfilesJListValueChanged_1($evt)
        }
}

class GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_3 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_3() {
    }
        [object] jinit_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_3_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_3()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.newProfileJButtonActionPerformed_1($evt)
        }
}

class GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_4 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_4() {
    }
        [object] jinit_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_4_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_4()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.deleteProfileJButtonActionPerformed_1($evt)
        }
}

class GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_5 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_5() {
    }
        [object] jinit_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_5_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_5()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.screenCaptureJRadioButtonActionPerformed_1($evt)
        }
}

class GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_6 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_6() {
    }
        [object] jinit_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_6_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_6()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.savedCaptureJRadioButtonActionPerformed_1($evt)
        }
}

class GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_7 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_7() {
    }
        [object] jinit_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_7_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_7()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.captureMotionAnalysisJCheckBoxActionPerformed_1($evt)
        }
}

class GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_8 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_8() {
    }
        [object] jinit_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_8_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_8()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.captureComparisonJCheckBoxActionPerformed_1($evt)
        }
}


