# Generated Code Do Not Modify
# package org.allbinary.input.automation

class InputAutomationJFrame : JFrame {
    static [string] $jinterfaces = ' InputAutomationConfigurationModuleChangeListener InputAutomationRobotChangeListener HelpSetListener '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $inputAutomationModuleConfigurations = $null
    [object] $inputAutomationModuleFactory = $null
    [object] $inputAutomationModuleInterface = $null
    [object] $runnableInterface = $null
    [object] $thread = $null
    [object] $helpSet = $null
    [object] $uri = $null
    [object] $aboutJMenuItem = $null
    [object] $automationModuleConfigurationJPanel = $null
    [object] $gameRobotJTabbedPane = $null
    [object] $helpJMenuItem = $null
    [object] $inputAutomationModuleJList = $null
    [object] $inputAutomationModuleJPanel = $null
    [object] $jScrollPane1 = $null
    [object] $mainJMenuBar = $null
    [object] $modulesJMenuItem = $null
    [object] $noModuleSelectedJDialog = $null
    [object] $noModuleSelectedJLabel = $null
    [object] $optionsJMenu = $null
    [object] $processingJMenu = $null
    [object] $startJMenuItem = $null
    [object] $stopJMenuItem = $null
    [object] $stopOnFocusJCheckBoxMenuItem = $null
    [object] $subscriptionJMenuItem = $null
    [object] $toolsJMenu = $null
    [object] $updatesJMenuItem = $null
    static [object] $INPUTAUTOMATION_JFRAME = $null

    [void] initFields_InputAutomationJFrame() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.inputAutomationModuleConfigurations = [InputAutomationModuleConfigurations]::new().jinit_InputAutomationModuleConfigurations_0()
        $this.uri = [JURI]::new().jinit_JURI_1('http://geocities.com/allbinary/')
    }
    [object] jinit_InputAutomationJFrame_0() {
        $this.jinit_JFrame_0()
        $this.initFields_InputAutomationJFrame()
        $this.initComponents_0()
        $url = [JR]::getClass($this).getResource_1('/help/Help.hs')
        $this.logUtil.putF_3(('URL: ' + [JR]::str($url)), $this, $this.commonStrings.CONSTRUCTOR)
        $this.helpSet = [JavaHelpUtil]::getInstance_0().getHelpSet_1($url)
        $url = [JR]::getClass($this).getResource_1('/resources/allbinaryicon8bit.jpg')
        $imageIcon = [ImageIcon]::new().jinit_ImageIcon_1($url)
        $this.setIconImage_1($imageIcon.getImage_0())
        $this.init_0()
        return $this
    }
    [void] helpSetAdded_1($helpSetEvent) {
        $this.helpSet.add_1($helpSetEvent.getHelpSet_0())
    }
    [void] helpSetRemoved_1($helpSetEvent) {
        $this.helpSet.remove_1($helpSetEvent.getHelpSet_0())
    }
    [void] init_0() {
        $inputAutomationConfigurationFactory = [InputAutomationConfigurationFactory]::getInstance_0()
        $inputAutomationConfigurationFactory.init_1([InputAutomationClientInformationFactory]::getInstance_0())
        $inputAutomationModuleConfigurationList = $inputAutomationConfigurationFactory.inputAutomationConfiguration.getInputAutomationModuleConfigurationList_0()
        if (([JR]::isNull($inputAutomationModuleConfigurationList))) {
        } else {
            $this.inputAutomationModuleConfigurations = [InputAutomationModuleConfigurations]::new().jinit_InputAutomationModuleConfigurations_1($inputAutomationModuleConfigurationList)
        }
        $this.inputAutomationModuleFactory = [InputAutomationModuleFactoryFactory]::new().jinit_InputAutomationModuleFactoryFactory_2($this.inputAutomationModuleConfigurations, $this)
        ([JListSwingWorker]::new().jinit_JListSwingWorker_2($this.inputAutomationModuleJList, $this.inputAutomationModuleFactory.getListModel_0())).execute_0()
        $this.gameRobotJTabbedPane.setEnabledAt_2(1, $false)
        $this.gameRobotJTabbedPane.setSelectedIndex_1(0)
    }
    [void] initComponents_0() {
        $this.noModuleSelectedJDialog = [JDialog]::new().jinit_JDialog_0()
        $this.noModuleSelectedJLabel = [JLabel]::new().jinit_JLabel_0()
        $this.gameRobotJTabbedPane = [JTabbedPane]::new().jinit_JTabbedPane_0()
        $this.inputAutomationModuleJPanel = [JPanel]::new().jinit_JPanel_0()
        $this.jScrollPane1 = [JScrollPane]::new().jinit_JScrollPane_0()
        $this.inputAutomationModuleJList = [JList]::new().jinit_JList_0()
        $this.automationModuleConfigurationJPanel = [JPanel]::new().jinit_JPanel_0()
        $this.mainJMenuBar = [JMenuBar]::new().jinit_JMenuBar_0()
        $this.processingJMenu = [JMenu]::new().jinit_JMenu_0()
        $this.startJMenuItem = [JMenuItem]::new().jinit_JMenuItem_0()
        $this.stopJMenuItem = [JMenuItem]::new().jinit_JMenuItem_0()
        $this.optionsJMenu = [JMenu]::new().jinit_JMenu_0()
        $this.stopOnFocusJCheckBoxMenuItem = [JCheckBoxMenuItem]::new().jinit_JCheckBoxMenuItem_0()
        $this.toolsJMenu = [JMenu]::new().jinit_JMenu_0()
        $this.helpJMenuItem = [JMenuItem]::new().jinit_JMenuItem_0()
        $this.updatesJMenuItem = [JMenuItem]::new().jinit_JMenuItem_0()
        $this.subscriptionJMenuItem = [JMenuItem]::new().jinit_JMenuItem_0()
        $this.modulesJMenuItem = [JMenuItem]::new().jinit_JMenuItem_0()
        $this.aboutJMenuItem = [JMenuItem]::new().jinit_JMenuItem_0()
        $this.noModuleSelectedJDialog.setMinimumSize_1([Dimension]::new().jinit_Dimension_2(200, 100))
        $this.noModuleSelectedJLabel.setText_1('Please Select A Module')
        $noModuleSelectedJDialogLayout = [GroupLayout]::new().jinit_GroupLayout_1($this.noModuleSelectedJDialog.getContentPane_0())
        $this.noModuleSelectedJDialog.getContentPane_0().setLayout_1($noModuleSelectedJDialogLayout)
        $noModuleSelectedJDialogLayout.setHorizontalGroup_1($noModuleSelectedJDialogLayout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGroup_1($noModuleSelectedJDialogLayout.createSequentialGroup_0().addContainerGap_0().addComponent_1($this.noModuleSelectedJLabel).addContainerGap_2([GroupLayout]::DEFAULT_SIZE, [JShort]::MAX_VALUE)))
        $noModuleSelectedJDialogLayout.setVerticalGroup_1($noModuleSelectedJDialogLayout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addComponent_5($this.noModuleSelectedJLabel, [GroupLayout]::Alignment.TRAILING, [GroupLayout]::DEFAULT_SIZE, 48, [JShort]::MAX_VALUE))
        $this.setDefaultCloseOperation_1([WindowConstants]::EXIT_ON_CLOSE)
        $this.setMinimumSize_1([Dimension]::new().jinit_Dimension_2(325, 215))
        $this.setResizable_1($false)
        $this.addWindowFocusListener_1([InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_1]::new().jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_1_1($this))
        $this.addFocusListener_1([InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_2]::new().jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_2_1($this))
        $this.gameRobotJTabbedPane.setMinimumSize_1([Dimension]::new().jinit_Dimension_2(320, 200))
        $this.inputAutomationModuleJList.setMinimumSize_1([Dimension]::new().jinit_Dimension_2(200, 0))
        $this.inputAutomationModuleJList.addListSelectionListener_1([InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_3]::new().jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_3_1($this))
        $this.jScrollPane1.setViewportView_1($this.inputAutomationModuleJList)
        $inputAutomationModuleJPanelLayout = [GroupLayout]::new().jinit_GroupLayout_1($this.inputAutomationModuleJPanel)
        $this.inputAutomationModuleJPanel.setLayout_1($inputAutomationModuleJPanelLayout)
        $inputAutomationModuleJPanelLayout.setHorizontalGroup_1($inputAutomationModuleJPanelLayout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGroup_1($inputAutomationModuleJPanelLayout.createSequentialGroup_0().addComponent_4($this.jScrollPane1, [GroupLayout]::PREFERRED_SIZE, 199, [GroupLayout]::PREFERRED_SIZE).addContainerGap_2(367, [JShort]::MAX_VALUE)))
        $inputAutomationModuleJPanelLayout.setVerticalGroup_1($inputAutomationModuleJPanelLayout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGroup_1($inputAutomationModuleJPanelLayout.createSequentialGroup_0().addComponent_4($this.jScrollPane1, [GroupLayout]::PREFERRED_SIZE, 330, [GroupLayout]::PREFERRED_SIZE).addContainerGap_2([GroupLayout]::DEFAULT_SIZE, [JShort]::MAX_VALUE)))
        $this.gameRobotJTabbedPane.addTab_2('Modules', $this.inputAutomationModuleJPanel)
        $automationModuleConfigurationJPanelLayout = [GroupLayout]::new().jinit_GroupLayout_1($this.automationModuleConfigurationJPanel)
        $this.automationModuleConfigurationJPanel.setLayout_1($automationModuleConfigurationJPanelLayout)
        $automationModuleConfigurationJPanelLayout.setHorizontalGroup_1($automationModuleConfigurationJPanelLayout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGap_3(0, 566, [JShort]::MAX_VALUE))
        $automationModuleConfigurationJPanelLayout.setVerticalGroup_1($automationModuleConfigurationJPanelLayout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGap_3(0, 334, [JShort]::MAX_VALUE))
        $this.gameRobotJTabbedPane.addTab_2('Configuration', $this.automationModuleConfigurationJPanel)
        $this.processingJMenu.setText_1('Processing')
        $this.processingJMenu.setToolTipText_1('Set module processing state')
        $this.startJMenuItem.setText_1($this.commonStrings.START)
        $this.startJMenuItem.addActionListener_1([InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_4]::new().jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_4_1($this))
        $this.processingJMenu.add_1($this.startJMenuItem)
        $this.stopJMenuItem.setText_1('Stop')
        $this.stopJMenuItem.addActionListener_1([InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_5]::new().jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_5_1($this))
        $this.processingJMenu.add_1($this.stopJMenuItem)
        $this.mainJMenuBar.add_1($this.processingJMenu)
        $this.optionsJMenu.setText_1('Options')
        $this.optionsJMenu.addActionListener_1([InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_6]::new().jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_6_1($this))
        $this.stopOnFocusJCheckBoxMenuItem.setSelected_1($true)
        $this.stopOnFocusJCheckBoxMenuItem.setEnabled_1($false)
        $this.stopOnFocusJCheckBoxMenuItem.setLabel_1('Stop Module On Focus')
        $this.stopOnFocusJCheckBoxMenuItem.addActionListener_1([InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_7]::new().jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_7_1($this))
        $this.optionsJMenu.add_1($this.stopOnFocusJCheckBoxMenuItem)
        $this.mainJMenuBar.add_1($this.optionsJMenu)
        $this.toolsJMenu.setText_1('Help')
        $this.helpJMenuItem.setText_1('Help')
        $this.helpJMenuItem.addActionListener_1([InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_8]::new().jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_8_1($this))
        $this.toolsJMenu.add_1($this.helpJMenuItem)
        $this.updatesJMenuItem.setText_1('Updates')
        $this.updatesJMenuItem.addActionListener_1([InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_9]::new().jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_9_1($this))
        $this.toolsJMenu.add_1($this.updatesJMenuItem)
        $this.subscriptionJMenuItem.setText_1('Subscription')
        $this.subscriptionJMenuItem.addActionListener_1([InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_10]::new().jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_10_1($this))
        $this.toolsJMenu.add_1($this.subscriptionJMenuItem)
        $this.modulesJMenuItem.setText_1('Module Manager')
        $this.modulesJMenuItem.addActionListener_1([InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_11]::new().jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_11_1($this))
        $this.toolsJMenu.add_1($this.modulesJMenuItem)
        $this.aboutJMenuItem.setText_1('About')
        $this.aboutJMenuItem.addActionListener_1([InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_12]::new().jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_12_1($this))
        $this.toolsJMenu.add_1($this.aboutJMenuItem)
        $this.mainJMenuBar.add_1($this.toolsJMenu)
        $this.setJMenuBar_1($this.mainJMenuBar)
        $layout = [GroupLayout]::new().jinit_GroupLayout_1($this.getContentPane_0())
        $this.getContentPane_0().setLayout_1($layout)
        $layout.setHorizontalGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addComponent_5($this.gameRobotJTabbedPane, [GroupLayout]::Alignment.TRAILING, [GroupLayout]::DEFAULT_SIZE, 571, [JShort]::MAX_VALUE))
        $layout.setVerticalGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addComponent_5($this.gameRobotJTabbedPane, [GroupLayout]::Alignment.TRAILING, [GroupLayout]::DEFAULT_SIZE, 359, [JShort]::MAX_VALUE))
        $this.pack_0()
    }
    [void] subscriptionJMenuItemActionPerformed_1($evt) {
        try {
            [Desktop]::getDesktop_0().browse_1($this.uri)
        } catch {
            $jcaughtN90411 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN90411, [Exception])) {
                $e = $jcaughtN90411
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'subscriptionJMenuItemActionPerformed', $e)
            } else {
                throw $jcaughtN90411
            }
        }
    }
    [void] updatesJMenuItemActionPerformed_1($evt) {
        try {
            [Desktop]::getDesktop_0().browse_1($this.uri)
        } catch {
            $jcaughtN90622 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN90622, [Exception])) {
                $e = $jcaughtN90622
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'updatesJMenuItemActionPerformed', $e)
            } else {
                throw $jcaughtN90622
            }
        }
    }
    [void] aboutJMenuItemActionPerformed_1($evt) {
        $textJDialog = [BasicTextJDialog]::new().jinit_BasicTextJDialog_1('Copyright (c) 2002-2007 AllBinary')
        $textJDialog.setVisible_1($true)
        $textJDialog.setLocationRelativeTo_1($this)
    }
    [void] modulesJMenuItemActionPerformed_1($evt) {
        try {
            [DesktopBundle]::new().jinit_DesktopBundle_0().start_0()
        } catch {
            $jcaughtN90999 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN90999, [Exception])) {
                $e = $jcaughtN90999
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'modulesJMenuItemActionPerformed', $e)
            } else {
                throw $jcaughtN90999
            }
        }
    }
    [void] helpJMenuItemActionPerformed_1($evt) {
        [JavaHelpUtil]::getInstance_0().show_1($this.helpSet)
    }
    [void] stopOnFocusJCheckBoxMenuItemActionPerformed_1($evt) {
    }
    [void] optionsJMenuActionPerformed_1($evt) {
    }
    [void] formWindowLostFocus_1($evt) {
        $this.logUtil.putF_3('Nothing', $this, 'focusLost')
    }
    [void] formWindowGainedFocus_1($evt) {
        if ($this.stopOnFocusJCheckBoxMenuItem.isSelected_0()) {
            $this.logUtil.putF_3('Stopping', $this, 'focusGained')
            if ((-not [JR]::isNull($this.runnableInterface))) {
                $this.runnableInterface.setRunning_1($false)
            }
        }
    }
    [void] formFocusLost_1($evt) {
    }
    [void] formFocusGained_1($evt) {
    }
    [void] inputAutomationModuleJListValueChanged_1($evt) {
        try {
            $gameAutomationRobotModuleNameString = $this.inputAutomationModuleJList.getSelectedValue_0()
            if ((-not [JR]::isNull($gameAutomationRobotModuleNameString))) {
                $this.inputAutomationModuleInterface = $this.inputAutomationModuleFactory.getInstance_1($gameAutomationRobotModuleNameString)
                $this.getAutomationModuleConfigurationJPanel_0().removeAll_0()
                $layout = $this.getAutomationModuleConfigurationJPanel_0().getLayout_0()
                $layout.setHorizontalGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGap_3(0, 395, [JShort]::MAX_VALUE).addComponent_4($this.inputAutomationModuleInterface.getConfigurationJPanel_0(), [GroupLayout]::PREFERRED_SIZE, [GroupLayout]::DEFAULT_SIZE, [GroupLayout]::PREFERRED_SIZE))
                $layout.setVerticalGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGap_3(0, 256, [JShort]::MAX_VALUE).addComponent_4($this.inputAutomationModuleInterface.getConfigurationJPanel_0(), [GroupLayout]::PREFERRED_SIZE, [GroupLayout]::DEFAULT_SIZE, [GroupLayout]::PREFERRED_SIZE))
                $this.gameRobotJTabbedPane.setEnabledAt_2(1, $true)
                $this.logUtil.putF_3((('Setting Module: ' + $gameAutomationRobotModuleNameString) + ' and Configuration JPanel'), $this, 'gameAutomationRobotModuleJListValueChanged')
            } else {
                $this.logUtil.putF_3('Module name was null', $this, 'gameAutomationRobotModuleJListValueChanged')
                $this.gameRobotJTabbedPane.setEnabledAt_2(1, $false)
            }
        } catch {
            $jcaughtN91835 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN91835, [Exception])) {
                $e = $jcaughtN91835
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'gameAutomationRobotModuleJListValueChanged', $e)
            } else {
                throw $jcaughtN91835
            }
        }
    }
    [void] stopJMenuItemActionPerformed_1($evt) {
        if ((-not [JR]::isNull($this.runnableInterface))) {
            $this.runnableInterface.setRunning_1($false)
        } else {
            $this.noModuleSelectedJDialog.setVisible_1($true)
            $this.noModuleSelectedJDialog.setLocationRelativeTo_1($this)
        }
    }
    [void] startJMenuItemActionPerformed_1($evt) {
        try {
            $this.logUtil.putF_3('Starting', $this, 'startJMenuItemActionPerformed')
            if ((-not [JR]::isNull($this.inputAutomationModuleInterface))) {
                $this.runnableInterface = $this.inputAutomationModuleInterface.getInstance_0()
                if ((-not [JR]::isNull($this.runnableInterface))) {
                    $this.thread = [Thread]::new().jinit_Thread_1($this.runnableInterface)
                    $this.thread.setPriority_1([JR]::i32([Thread]::MIN_PRIORITY + 1))
                    $this.thread.start_0()
                } else {
                    $this.logUtil.putF_3('Runnnable was null', $this, 'startJMenuItemActionPerformed')
                    $this.noModuleSelectedJDialog.setVisible_1($true)
                    $this.noModuleSelectedJDialog.setLocationRelativeTo_1($this)
                }
            } else {
                $this.logUtil.putF_3('InputAutomationModuleInterface was null', $this, 'startJMenuItemActionPerformed')
                $this.noModuleSelectedJDialog.setVisible_1($true)
                $this.noModuleSelectedJDialog.setLocationRelativeTo_1($this)
            }
        } catch {
            $jcaughtN92942 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN92942, [Exception])) {
                $e = $jcaughtN92942
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'startJMenuItemActionPerformed', $e)
            } else {
                throw $jcaughtN92942
            }
        }
    }
    static [object] getInstance_0() {
        return [InputAutomationJFrame]::INPUTAUTOMATION_JFRAME
        return $null
    }
    static [void] destroy_0() {
        [InputAutomationJFrame]::INPUTAUTOMATION_JFRAME.setVisible_1($false)
    }
    static [void] create_1($inputAutomationBundleActivatorListenerInterface) {
        [LogConfigTypeFactory]::getInstance_0()
        $appUrlGlobals = [AppUrlGlobals]::new().jinit_AppUrlGlobals_0()
        $appUrlGlobals.setWebappPath_1('G:/mnt/bc/mydev/work_automation/automation/run/')
        [URLGLOBALS]::init_1($appUrlGlobals)
        [WebappClassLoaderInfo]::setLoader_1([JR]::getClass($appUrlGlobals).getClassLoader_0())
        [EventQueue]::invokeLater_1([InputAutomationJFrame_InputAutomationJFrame_Anon_create_1]::new().jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_create_1_1($inputAutomationBundleActivatorListenerInterface))
    }
    static [void] main_1($args_) {
        [InputAutomationJFrame]::create_1($null)
    }
    [object] getAutomationModuleConfigurationJPanel_0() {
        return $this.automationModuleConfigurationJPanel
        return $null
    }
    [void] setAutomationModuleConfigurationJPanel_1($automationModuleConfigurationJPanel_l) {
        $this.automationModuleConfigurationJPanel = $automationModuleConfigurationJPanel_l
    }
    [void] onAdd_1([object]$inputAutomationRobotChangeEvent) {
        try {
            $this.logUtil.putF_3($this.commonStrings.START, $this, 'onAdd')
            [InputRobotFactory]::getInstance_0().add_1($inputAutomationRobotChangeEvent.getInputAutomationRobotInterfaceWrapper_0().getInputRobotInterface_0())
        } catch {
            $jcaughtN94220 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN94220, [Exception])) {
                $e = $jcaughtN94220
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'onAdd', $e)
            } else {
                throw $jcaughtN94220
            }
        }
    }
    [void] onRemove_1([object]$inputAutomationRobotChangeEvent) {
        try {
            $this.logUtil.putF_3($this.commonStrings.START, $this, 'onRemove')
            [InputRobotFactory]::getInstance_0().add_1($inputAutomationRobotChangeEvent.getInputAutomationRobotInterfaceWrapper_0().getInputRobotInterface_0())
        } catch {
            $jcaughtN94481 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN94481, [Exception])) {
                $e = $jcaughtN94481
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'onRemove', $e)
            } else {
                throw $jcaughtN94481
            }
        }
    }
    [void] onAdd_1([object]$inputAutomationConfigurationChangeEvent) {
        try {
            $this.logUtil.putF_3($this.commonStrings.START, $this, 'onAdd')
            $this.inputAutomationModuleConfigurations.add_1($inputAutomationConfigurationChangeEvent.getInputAutomationModuleConfiguration_0())
            $this.init_0()
        } catch {
            $jcaughtN94742 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN94742, [Exception])) {
                $e = $jcaughtN94742
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'onAdd', $e)
            } else {
                throw $jcaughtN94742
            }
        }
    }
    [void] onRemove_1([object]$inputAutomationConfigurationChangeEvent) {
        try {
            $this.logUtil.putF_3($this.commonStrings.START, $this, 'onRemove')
            $inputAutomationConfiguration = [InputAutomationConfigurationFactory]::getInstance_0().inputAutomationConfiguration
            $inputAutomationModuleConfigurationList = $inputAutomationConfiguration.getInputAutomationModuleConfigurationList_0()
            if (([JR]::isNull($inputAutomationModuleConfigurationList))) {
                $logUtil_l = [LogUtil]::getInstance_0()
                $commonStrings_l = [CommonStrings]::getInstance_0()
                $logUtil_l.putF_3(('inputAutomationModuleConfigurationList: ' + [JR]::str($inputAutomationModuleConfigurationList)), $this, $commonStrings_l.INIT)
                throw [JR]::throwable([Exception]::new().jinit_Exception_0())
            }
            $inputAutomationModuleConfigurations_l = [InputAutomationModuleConfigurations]::new().jinit_InputAutomationModuleConfigurations_1($inputAutomationConfiguration.getInputAutomationModuleConfigurationList_0())
            $inputAutomationModuleConfigurations_l.remove_1($inputAutomationConfigurationChangeEvent.getInputAutomationModuleConfiguration_0())
            $this.init_0()
        } catch {
            $jcaughtN95009 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN95009, [Exception])) {
                $e = $jcaughtN95009
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'onRemove', $e)
            } else {
                throw $jcaughtN95009
            }
        }
    }
}

class InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_1 : JObject {
    static [string] $jinterfaces = ' WindowFocusListener '
    [object] $jouter = $null

    [void] initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_1() {
    }
        [object] jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_1_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_1()
            $this.jouter = $jouter_l
            return $this
        }
        [void] windowGainedFocus_1($evt) {
            $this.jouter.formWindowGainedFocus_1($evt)
        }
        [void] windowLostFocus_1($evt) {
            $this.jouter.formWindowLostFocus_1($evt)
        }
}

class InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_2 : FocusAdapter {
    [object] $jouter = $null

    [void] initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_2() {
    }
        [object] jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_2_1($jouter_l) {
            $this.jinit_FocusAdapter_0()
            $this.initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_2()
            $this.jouter = $jouter_l
            return $this
        }
        [void] focusGained_1($evt) {
            $this.jouter.formFocusGained_1($evt)
        }
        [void] focusLost_1($evt) {
            $this.jouter.formFocusLost_1($evt)
        }
}

class InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_3 : JObject {
    static [string] $jinterfaces = ' ListSelectionListener '
    [object] $jouter = $null

    [void] initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_3() {
    }
        [object] jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_3_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_3()
            $this.jouter = $jouter_l
            return $this
        }
        [void] valueChanged_1($evt) {
            $this.jouter.inputAutomationModuleJListValueChanged_1($evt)
        }
}

class InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_4 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_4() {
    }
        [object] jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_4_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_4()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.startJMenuItemActionPerformed_1($evt)
        }
}

class InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_5 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_5() {
    }
        [object] jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_5_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_5()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.stopJMenuItemActionPerformed_1($evt)
        }
}

class InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_6 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_6() {
    }
        [object] jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_6_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_6()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.optionsJMenuActionPerformed_1($evt)
        }
}

class InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_7 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_7() {
    }
        [object] jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_7_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_7()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.stopOnFocusJCheckBoxMenuItemActionPerformed_1($evt)
        }
}

class InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_8 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_8() {
    }
        [object] jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_8_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_8()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.helpJMenuItemActionPerformed_1($evt)
        }
}

class InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_9 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_9() {
    }
        [object] jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_9_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_9()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.updatesJMenuItemActionPerformed_1($evt)
        }
}

class InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_10 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_10() {
    }
        [object] jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_10_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_10()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.subscriptionJMenuItemActionPerformed_1($evt)
        }
}

class InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_11 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_11() {
    }
        [object] jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_11_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_11()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.modulesJMenuItemActionPerformed_1($evt)
        }
}

class InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_12 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_12() {
    }
        [object] jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_12_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_12()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.aboutJMenuItemActionPerformed_1($evt)
        }
}

class InputAutomationJFrame_InputAutomationJFrame_Anon_create_1 : ARunnable {
    [object] $inputAutomationBundleActivatorListenerInterface = $null

    [void] initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_create_1() {
    }
        [object] jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_create_1_1($inputAutomationBundleActivatorListenerInterface_l) {
            $this.jinit_ARunnable_0()
            $this.initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_create_1()
            $this.inputAutomationBundleActivatorListenerInterface = $inputAutomationBundleActivatorListenerInterface_l
            return $this
        }
        [void] run_0() {
            $logUtil = [LogUtil]::getInstance_0()
            $commonStrings = [CommonStrings]::getInstance_0()
            try {
                $logUtil.putF_3('Running', $this, $commonStrings.RUN)
                [InputAutomationJFrame]::INPUTAUTOMATION_JFRAME = [InputAutomationJFrame]::new().jinit_InputAutomationJFrame_0()
                [InputRobotFactory]::getInstance_0().addListener_1([InputAutomationJFrame]::getInstance_0())
                if ((-not [JR]::isNull($this.inputAutomationBundleActivatorListenerInterface))) {
                    $this.inputAutomationBundleActivatorListenerInterface.registerAsService_0()
                    $this.inputAutomationBundleActivatorListenerInterface.useServices_0()
                }
                [InputAutomationJFrame]::INPUTAUTOMATION_JFRAME.setVisible_1($true)
            } catch {
                $jcaughtN98741 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN98741, [Exception])) {
                    $e = $jcaughtN98741
                $logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.RUN, $e)
                } else {
                    throw $jcaughtN98741
                }
            }
        }
}


