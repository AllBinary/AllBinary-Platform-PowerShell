# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.generic.configuration.profile.actions

class GenericProfileActionJPanel : JPanel {
    [object] $logUtil = $null
    [object] $genericProfileAction = $null
    [object] $genericProfileActionScriptJPanel = $null
    [object] $blankProfileActionScriptJPanel = $null
    [object] $genericProfileActionScriptJScrollPane = $null
    [object] $ifJLabel = $null
    [object] $newAlwaysJButton = $null
    [object] $newColorAtJButton = $null
    [object] $newTimeIntervalJButton = $null

    [void] initFields_GenericProfileActionJPanel() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_GenericProfileActionJPanel_0() {
        $this.jinit_JPanel_0()
        $this.initFields_GenericProfileActionJPanel()
        $this.initComponents_0()
        return $this
    }
    [void] updateProfileActionUI_0() {
        $this.blankProfileActionScriptJPanel.removeAll_0()
        $genericProfileActionScriptJPanel_l = [GenericProfileActionScriptJPanel]::new().jinit_GenericProfileActionScriptJPanel_0()
        [JTreeInterfaceFactory]::getInstance_0().set_1($genericProfileActionScriptJPanel_l)
        $this.setGenericProfileActionScriptJPanel_1($genericProfileActionScriptJPanel_l)
        $this.getGenericProfileActionScriptJPanel_0().setGenericProfileActionScript_1($this.getGenericProfileAction_0().getGenericProfileActionScript_0())
        $this.getGenericProfileActionScriptJPanel_0().updateJTree_0()
        $layout = $this.blankProfileActionScriptJPanel.getLayout_0()
        $layout.setHorizontalGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGap_3(0, 395, [JShort]::MAX_VALUE).addComponent_4($this.getGenericProfileActionScriptJPanel_0(), [GroupLayout]::PREFERRED_SIZE, [GroupLayout]::DEFAULT_SIZE, [GroupLayout]::PREFERRED_SIZE))
        $layout.setVerticalGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGap_3(0, 256, [JShort]::MAX_VALUE).addComponent_4($this.getGenericProfileActionScriptJPanel_0(), [GroupLayout]::PREFERRED_SIZE, [GroupLayout]::DEFAULT_SIZE, [GroupLayout]::PREFERRED_SIZE))
        $this.logUtil.putF_3('Updated UI', $this, 'updateUI')
    }
    [object] getGenericProfileAction_0() {
        return $this.genericProfileAction
        return $null
    }
    [void] setGenericProfileAction_1($genericProfileAction_l) {
        $this.genericProfileAction = $genericProfileAction_l
    }
    [object] getGenericProfileActionScriptJPanel_0() {
        return $this.genericProfileActionScriptJPanel
        return $null
    }
    [void] setGenericProfileActionScriptJPanel_1($genericProfileActionScriptJPanel_l) {
        $this.genericProfileActionScriptJPanel = $genericProfileActionScriptJPanel_l
    }
    [void] initComponents_0() {
        $this.genericProfileActionScriptJScrollPane = [JScrollPane]::new().jinit_JScrollPane_0()
        $this.blankProfileActionScriptJPanel = [JPanel]::new().jinit_JPanel_0()
        $this.ifJLabel = [JLabel]::new().jinit_JLabel_0()
        $this.newColorAtJButton = [JButton]::new().jinit_JButton_0()
        $this.newTimeIntervalJButton = [JButton]::new().jinit_JButton_0()
        $this.newAlwaysJButton = [JButton]::new().jinit_JButton_0()
        $this.setMinimumSize_1([Dimension]::new().jinit_Dimension_2(440, 275))
        $this.setPreferredSize_1([Dimension]::new().jinit_Dimension_2(440, 275))
        $this.genericProfileActionScriptJScrollPane.setPreferredSize_1([Dimension]::new().jinit_Dimension_2(474, 270))
        $this.blankProfileActionScriptJPanel.setMinimumSize_1([Dimension]::new().jinit_Dimension_2(400, 200))
        $blankProfileActionScriptJPanelLayout = [GroupLayout]::new().jinit_GroupLayout_1($this.blankProfileActionScriptJPanel)
        $this.blankProfileActionScriptJPanel.setLayout_1($blankProfileActionScriptJPanelLayout)
        $blankProfileActionScriptJPanelLayout.setHorizontalGroup_1($blankProfileActionScriptJPanelLayout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGap_3(0, 9996, [JShort]::MAX_VALUE))
        $blankProfileActionScriptJPanelLayout.setVerticalGroup_1($blankProfileActionScriptJPanelLayout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGap_3(0, 9967, [JShort]::MAX_VALUE))
        $this.genericProfileActionScriptJScrollPane.setViewportView_1($this.blankProfileActionScriptJPanel)
        $this.ifJLabel.setText_1('Conditions:')
        $this.newColorAtJButton.setText_1('Color Range At')
        $this.newColorAtJButton.addActionListener_1([GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_1]::new().jinit_GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_1_1($this))
        $this.newTimeIntervalJButton.setText_1('Time Interval')
        $this.newTimeIntervalJButton.addActionListener_1([GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_2]::new().jinit_GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_2_1($this))
        $this.newAlwaysJButton.setText_1('Always On/Off')
        $this.newAlwaysJButton.addActionListener_1([GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_3]::new().jinit_GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_3_1($this))
        $layout = [GroupLayout]::new().jinit_GroupLayout_1($this)
        $this.setLayout_1($layout)
        $layout.setHorizontalGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGroup_1($layout.createSequentialGroup_0().addComponent_1($this.ifJLabel).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addComponent_1($this.newColorAtJButton).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addComponent_1($this.newTimeIntervalJButton).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addComponent_1($this.newAlwaysJButton).addContainerGap_2(61, [JShort]::MAX_VALUE)).addComponent_4($this.genericProfileActionScriptJScrollPane, [GroupLayout]::DEFAULT_SIZE, 440, [JShort]::MAX_VALUE))
        $layout.setVerticalGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGroup_1($layout.createSequentialGroup_0().addGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.BASELINE).addComponent_4($this.ifJLabel, [GroupLayout]::PREFERRED_SIZE, 14, [GroupLayout]::PREFERRED_SIZE).addComponent_1($this.newColorAtJButton).addComponent_1($this.newTimeIntervalJButton).addComponent_1($this.newAlwaysJButton)).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addComponent_4($this.genericProfileActionScriptJScrollPane, [GroupLayout]::DEFAULT_SIZE, 246, [JShort]::MAX_VALUE)))
    }
    [void] newTimeIntervalJButtonActionPerformed_1($evt) {
        $this.logUtil.putF_3('New Time Interval Action Condition', $this, 'newTimeIntervalJButtonActionPerformed')
        $this.getGenericProfileAction_0().getGenericProfileActionScript_0().addCondition_1([TimeIntervalActionScriptCondition]::new().jinit_TimeIntervalActionScriptCondition_0())
        $this.updateProfileActionUI_0()
    }
    [void] newAlwaysJButtonActionPerformed_1($evt) {
        $this.logUtil.putF_3('New EveryTime Action Condition', $this, 'newEveryTimeJButtonActionPerformed')
        $this.getGenericProfileAction_0().getGenericProfileActionScript_0().addCondition_1([AlwaysActionScriptCondition]::new().jinit_AlwaysActionScriptCondition_0())
        $this.updateProfileActionUI_0()
    }
    [void] newColorAtJButtonActionPerformed_1($evt) {
        $this.logUtil.putF_3('New Color At Action Condition', $this, 'newColorAtJButtonActionPerformed')
        $this.getGenericProfileAction_0().getGenericProfileActionScript_0().addCondition_1([ColorAtActionScriptCondition]::new().jinit_ColorAtActionScriptCondition_0())
        $this.updateProfileActionUI_0()
    }
}

class GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_1 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_1() {
    }
        [object] jinit_GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_1_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_1()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.newColorAtJButtonActionPerformed_1($evt)
        }
}

class GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_2 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_2() {
    }
        [object] jinit_GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_2_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_2()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.newTimeIntervalJButtonActionPerformed_1($evt)
        }
}

class GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_3 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_3() {
    }
        [object] jinit_GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_3_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_3()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.newAlwaysJButtonActionPerformed_1($evt)
        }
}


