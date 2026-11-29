# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script.condition

class ColorAtActionScriptConditionJPanel : JPanel {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $colorAtActionScriptConditionInterface = $null
    [object] $blueJLabel = $null
    [object] $colorAtActionJButton = $null
    [object] $colorAtActionJDialog = $null
    [object] $colorAtXJTextField = $null
    [object] $colorAtYJTextField = $null
    [object] $colorRangeJLabel = $null
    [object] $greenJLabel = $null
    [object] $jLabel1 = $null
    [object] $locationJLabel = $null
    [object] $maxBlueJTextField = $null
    [object] $maxGreenJTextField = $null
    [object] $maxJLabel = $null
    [object] $maxRedJTextField = $null
    [object] $minBlueJTextField = $null
    [object] $minGreenJTextField = $null
    [object] $minJLabel = $null
    [object] $minRedJTextField = $null
    [object] $okJButton = $null
    [object] $redJLabel = $null
    [object] $titleJLabel = $null
    [object] $xJLabel = $null
    [object] $yJLabel = $null

    [void] initFields_ColorAtActionScriptConditionJPanel() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_ColorAtActionScriptConditionJPanel_1($colorAtActionScriptConditionInterface_l) {
        $this.jinit_JPanel_0()
        $this.initFields_ColorAtActionScriptConditionJPanel()
        $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.CONSTRUCTOR)
        $this.initComponents_0()
        $this.colorAtActionScriptConditionInterface = $colorAtActionScriptConditionInterface_l
        $this.set_0()
        return $this
    }
    [void] set_0() {
        $colorRangeInterface = $this.colorAtActionScriptConditionInterface.getColorRangeInterface_0()
        $this.getMinRedJTextField_0().setText_1([JInteger]::toString_1($colorRangeInterface.getMinRed_0()))
        $this.getMaxRedJTextField_0().setText_1([JInteger]::toString_1($colorRangeInterface.getMaxRed_0()))
        $this.getMinGreenJTextField_0().setText_1([JInteger]::toString_1($colorRangeInterface.getMinGreen_0()))
        $this.getMaxGreenJTextField_0().setText_1([JInteger]::toString_1($colorRangeInterface.getMaxGreen_0()))
        $this.getMinBlueJTextField_0().setText_1([JInteger]::toString_1($colorRangeInterface.getMinBlue_0()))
        $this.getMaxBlueJTextField_0().setText_1([JInteger]::toString_1($colorRangeInterface.getMaxBlue_0()))
        $this.getColorAtXJTextField_0().setText_1([JInteger]::toString_1($this.colorAtActionScriptConditionInterface.getPoint_0().x))
        $this.getColorAtYJTextField_0().setText_1([JInteger]::toString_1($this.colorAtActionScriptConditionInterface.getPoint_0().y))
        $this.colorAtActionScriptConditionInterface.log_0()
    }
    [void] update_0() {
        $colorRangeInterface = $this.colorAtActionScriptConditionInterface.getColorRangeInterface_0()
        $colorRangeInterface.setMinRed_1([JInteger]::valueOf_1($this.getMinRedJTextField_0().getText_0()).intValue_0())
        $colorRangeInterface.setMaxRed_1([JInteger]::valueOf_1($this.getMaxRedJTextField_0().getText_0()).intValue_0())
        $colorRangeInterface.setMinGreen_1([JInteger]::valueOf_1($this.getMinGreenJTextField_0().getText_0()).intValue_0())
        $colorRangeInterface.setMaxGreen_1([JInteger]::valueOf_1($this.getMaxGreenJTextField_0().getText_0()).intValue_0())
        $colorRangeInterface.setMinBlue_1([JInteger]::valueOf_1($this.getMinBlueJTextField_0().getText_0()).intValue_0())
        $colorRangeInterface.setMaxBlue_1([JInteger]::valueOf_1($this.getMaxBlueJTextField_0().getText_0()).intValue_0())
        $xString = $this.getColorAtXJTextField_0().getText_0()
        if (((-not [StringValidationUtil]::getInstance_0().isEmpty_1($xString)) -and [StringValidationUtil]::getInstance_0().isNumber_1($xString))) {
            $this.colorAtActionScriptConditionInterface.getPoint_0().x = [JInteger]::parseInt_1($xString)
        }
        $yString = $this.getColorAtYJTextField_0().getText_0()
        if (((-not [StringValidationUtil]::getInstance_0().isEmpty_1($yString)) -and [StringValidationUtil]::getInstance_0().isNumber_1($yString))) {
            $this.colorAtActionScriptConditionInterface.getPoint_0().y = [JInteger]::parseInt_1($xString)
        }
        $this.colorAtActionScriptConditionInterface.log_0()
    }
    [object] getColorAtXJTextField_0() {
        return $this.colorAtXJTextField
        return $null
    }
    [void] setColorAtXJTextField_1($colorAtXJTextField_l) {
        $this.colorAtXJTextField = $colorAtXJTextField_l
    }
    [object] getColorAtYJTextField_0() {
        return $this.colorAtYJTextField
        return $null
    }
    [void] setColorAtYJTextField_1($colorAtYJTextField_l) {
        $this.colorAtYJTextField = $colorAtYJTextField_l
    }
    [object] getMaxBlueJTextField_0() {
        return $this.maxBlueJTextField
        return $null
    }
    [void] setMaxBlueJTextField_1($maxBlueJTextField_l) {
        $this.maxBlueJTextField = $maxBlueJTextField_l
    }
    [object] getMaxGreenJTextField_0() {
        return $this.maxGreenJTextField
        return $null
    }
    [void] setMaxGreenJTextField_1($maxGreenJTextField_l) {
        $this.maxGreenJTextField = $maxGreenJTextField_l
    }
    [object] getMaxRedJTextField_0() {
        return $this.maxRedJTextField
        return $null
    }
    [void] setMaxRedJTextField_1($maxRedJTextField_l) {
        $this.maxRedJTextField = $maxRedJTextField_l
    }
    [object] getMinBlueJTextField_0() {
        return $this.minBlueJTextField
        return $null
    }
    [void] setMinBlueJTextField_1($minBlueJTextField_l) {
        $this.minBlueJTextField = $minBlueJTextField_l
    }
    [object] getMinGreenJTextField_0() {
        return $this.minGreenJTextField
        return $null
    }
    [void] setMinGreenJTextField_1($minGreenJTextField_l) {
        $this.minGreenJTextField = $minGreenJTextField_l
    }
    [object] getMinRedJTextField_0() {
        return $this.minRedJTextField
        return $null
    }
    [void] setMinRedJTextField_1($minRedJTextField_l) {
        $this.minRedJTextField = $minRedJTextField_l
    }
    [object] getYJLabel_0() {
        return $this.yJLabel
        return $null
    }
    [void] setYJLabel_1($yJLabel_l) {
        $this.yJLabel = $yJLabel_l
    }
    [object] getColorAtActionJDialog_0() {
        return $this.colorAtActionJDialog
        return $null
    }
    [void] setColorAtActionJDialog_1($colorAtActionJDialog_l) {
        $this.colorAtActionJDialog = $colorAtActionJDialog_l
    }
    [void] initComponents_0() {
        $this.colorAtActionJDialog = [JDialog]::new().jinit_JDialog_0()
        $this.titleJLabel = [JLabel]::new().jinit_JLabel_0()
        $this.locationJLabel = [JLabel]::new().jinit_JLabel_0()
        $this.colorAtXJTextField = [JTextField]::new().jinit_JTextField_0()
        $this.xJLabel = [JLabel]::new().jinit_JLabel_0()
        $this.yJLabel = [JLabel]::new().jinit_JLabel_0()
        $this.colorAtYJTextField = [JTextField]::new().jinit_JTextField_0()
        $this.colorRangeJLabel = [JLabel]::new().jinit_JLabel_0()
        $this.redJLabel = [JLabel]::new().jinit_JLabel_0()
        $this.minJLabel = [JLabel]::new().jinit_JLabel_0()
        $this.maxJLabel = [JLabel]::new().jinit_JLabel_0()
        $this.greenJLabel = [JLabel]::new().jinit_JLabel_0()
        $this.blueJLabel = [JLabel]::new().jinit_JLabel_0()
        $this.minRedJTextField = [JTextField]::new().jinit_JTextField_0()
        $this.maxRedJTextField = [JTextField]::new().jinit_JTextField_0()
        $this.maxGreenJTextField = [JTextField]::new().jinit_JTextField_0()
        $this.minBlueJTextField = [JTextField]::new().jinit_JTextField_0()
        $this.maxBlueJTextField = [JTextField]::new().jinit_JTextField_0()
        $this.okJButton = [JButton]::new().jinit_JButton_0()
        $this.minGreenJTextField = [JTextField]::new().jinit_JTextField_0()
        $this.colorAtActionJButton = [JButton]::new().jinit_JButton_0()
        $this.jLabel1 = [JLabel]::new().jinit_JLabel_0()
        $this.colorAtActionJDialog.setMinimumSize_1([Dimension]::new().jinit_Dimension_2(350, 250))
        $this.titleJLabel.setText_1('              Color At Action Options            ')
        $this.locationJLabel.setText_1('Location:')
        $this.xJLabel.setText_1('X:')
        $this.yJLabel.setText_1('Y:')
        $this.colorRangeJLabel.setText_1('Color Range')
        $this.redJLabel.setText_1('Red:')
        $this.minJLabel.setText_1('Minimum')
        $this.maxJLabel.setText_1('Maximum')
        $this.greenJLabel.setText_1('Green:')
        $this.blueJLabel.setText_1('Blue:')
        $this.okJButton.setText_1('OK')
        $this.okJButton.addActionListener_1([ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_1]::new().jinit_ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_1_1($this))
        $colorAtActionJDialogLayout = [GroupLayout]::new().jinit_GroupLayout_1($this.colorAtActionJDialog.getContentPane_0())
        $this.colorAtActionJDialog.getContentPane_0().setLayout_1($colorAtActionJDialogLayout)
        $colorAtActionJDialogLayout.setHorizontalGroup_1($colorAtActionJDialogLayout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGroup_1($colorAtActionJDialogLayout.createSequentialGroup_0().addContainerGap_0().addGroup_1($colorAtActionJDialogLayout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGroup_1($colorAtActionJDialogLayout.createSequentialGroup_0().addGroup_1($colorAtActionJDialogLayout.createParallelGroup_1([GroupLayout]::Alignment.TRAILING).addComponent_1($this.okJButton).addGroup_1($colorAtActionJDialogLayout.createSequentialGroup_0().addGroup_1($colorAtActionJDialogLayout.createParallelGroup_2([GroupLayout]::Alignment.LEADING, $false).addGroup_1($colorAtActionJDialogLayout.createSequentialGroup_0().addGroup_1($colorAtActionJDialogLayout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addComponent_1($this.blueJLabel).addComponent_1($this.greenJLabel).addComponent_1($this.redJLabel).addComponent_1($this.colorRangeJLabel)).addGap_3(29, 29, 29)).addGroup_2([GroupLayout]::Alignment.TRAILING, $colorAtActionJDialogLayout.createSequentialGroup_0().addComponent_1($this.locationJLabel).addPreferredGap_3([LayoutStyle]::ComponentPlacement.RELATED, [GroupLayout]::DEFAULT_SIZE, [JShort]::MAX_VALUE).addComponent_1($this.xJLabel).addGap_3(18, 18, 18))).addGroup_1($colorAtActionJDialogLayout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addComponent_4($this.minBlueJTextField, [GroupLayout]::DEFAULT_SIZE, 40, [JShort]::MAX_VALUE).addComponent_4($this.minGreenJTextField, [GroupLayout]::DEFAULT_SIZE, 40, [JShort]::MAX_VALUE).addComponent_5($this.minJLabel, [GroupLayout]::Alignment.TRAILING, [GroupLayout]::DEFAULT_SIZE, [GroupLayout]::DEFAULT_SIZE, [JShort]::MAX_VALUE).addComponent_4($this.minRedJTextField, [GroupLayout]::DEFAULT_SIZE, 40, [JShort]::MAX_VALUE).addComponent_4($this.colorAtXJTextField, [GroupLayout]::DEFAULT_SIZE, 40, [JShort]::MAX_VALUE)).addGap_3(16, 16, 16))).addGap_3(6, 6, 6).addComponent_1($this.yJLabel).addGap_3(24, 24, 24).addGroup_1($colorAtActionJDialogLayout.createParallelGroup_1([GroupLayout]::Alignment.TRAILING).addComponent_5($this.maxJLabel, [GroupLayout]::Alignment.LEADING, [GroupLayout]::DEFAULT_SIZE, [GroupLayout]::DEFAULT_SIZE, [JShort]::MAX_VALUE).addGroup_2([GroupLayout]::Alignment.LEADING, $colorAtActionJDialogLayout.createSequentialGroup_0().addGap_3(1, 1, 1).addGroup_1($colorAtActionJDialogLayout.createParallelGroup_2([GroupLayout]::Alignment.LEADING, $false).addComponent_2($this.maxBlueJTextField, [GroupLayout]::Alignment.TRAILING).addComponent_5($this.maxRedJTextField, [GroupLayout]::Alignment.TRAILING, [GroupLayout]::DEFAULT_SIZE, 43, [JShort]::MAX_VALUE).addComponent_5($this.maxGreenJTextField, [GroupLayout]::Alignment.TRAILING, [GroupLayout]::PREFERRED_SIZE, 43, [GroupLayout]::PREFERRED_SIZE))).addComponent_5($this.colorAtYJTextField, [GroupLayout]::Alignment.LEADING, [GroupLayout]::DEFAULT_SIZE, 44, [JShort]::MAX_VALUE)).addGap_3(22, 22, 22)).addGroup_2([GroupLayout]::Alignment.TRAILING, $colorAtActionJDialogLayout.createSequentialGroup_0().addComponent_1($this.titleJLabel).addGap_3(33, 33, 33)))))
        $colorAtActionJDialogLayout.setVerticalGroup_1($colorAtActionJDialogLayout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGroup_1($colorAtActionJDialogLayout.createSequentialGroup_0().addContainerGap_0().addComponent_1($this.titleJLabel).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addGroup_1($colorAtActionJDialogLayout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGroup_1($colorAtActionJDialogLayout.createSequentialGroup_0().addGap_3(15, 15, 15).addGroup_1($colorAtActionJDialogLayout.createParallelGroup_1([GroupLayout]::Alignment.BASELINE).addComponent_1($this.xJLabel).addComponent_1($this.locationJLabel).addComponent_4($this.colorAtXJTextField, [GroupLayout]::PREFERRED_SIZE, [GroupLayout]::DEFAULT_SIZE, [GroupLayout]::PREFERRED_SIZE).addComponent_1($this.yJLabel)).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addGroup_1($colorAtActionJDialogLayout.createParallelGroup_1([GroupLayout]::Alignment.BASELINE).addComponent_1($this.minJLabel).addComponent_1($this.colorRangeJLabel)).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addGroup_1($colorAtActionJDialogLayout.createParallelGroup_1([GroupLayout]::Alignment.BASELINE).addComponent_4($this.minRedJTextField, [GroupLayout]::PREFERRED_SIZE, [GroupLayout]::DEFAULT_SIZE, [GroupLayout]::PREFERRED_SIZE).addComponent_1($this.redJLabel)).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addGroup_1($colorAtActionJDialogLayout.createParallelGroup_1([GroupLayout]::Alignment.BASELINE).addComponent_1($this.greenJLabel).addComponent_4($this.minGreenJTextField, [GroupLayout]::PREFERRED_SIZE, [GroupLayout]::DEFAULT_SIZE, [GroupLayout]::PREFERRED_SIZE)).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addGroup_1($colorAtActionJDialogLayout.createParallelGroup_1([GroupLayout]::Alignment.BASELINE).addComponent_1($this.blueJLabel).addComponent_4($this.minBlueJTextField, [GroupLayout]::PREFERRED_SIZE, [GroupLayout]::DEFAULT_SIZE, [GroupLayout]::PREFERRED_SIZE)).addPreferredGap_3([LayoutStyle]::ComponentPlacement.RELATED, 17, [JShort]::MAX_VALUE).addComponent_1($this.okJButton)).addGroup_1($colorAtActionJDialogLayout.createSequentialGroup_0().addGap_3(14, 14, 14).addComponent_4($this.colorAtYJTextField, [GroupLayout]::PREFERRED_SIZE, [GroupLayout]::DEFAULT_SIZE, [GroupLayout]::PREFERRED_SIZE).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addComponent_1($this.maxJLabel).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addComponent_4($this.maxRedJTextField, [GroupLayout]::PREFERRED_SIZE, [GroupLayout]::DEFAULT_SIZE, [GroupLayout]::PREFERRED_SIZE).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addComponent_4($this.maxGreenJTextField, [GroupLayout]::PREFERRED_SIZE, [GroupLayout]::DEFAULT_SIZE, [GroupLayout]::PREFERRED_SIZE).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addComponent_4($this.maxBlueJTextField, [GroupLayout]::PREFERRED_SIZE, [GroupLayout]::DEFAULT_SIZE, [GroupLayout]::PREFERRED_SIZE))).addContainerGap_0()))
        $this.setPreferredSize_1([Dimension]::new().jinit_Dimension_2(100, 0))
        $this.colorAtActionJButton.setText_1('Edit')
        $this.colorAtActionJButton.addActionListener_1([ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_2]::new().jinit_ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_2_1($this))
        $this.jLabel1.setText_1('Color At:')
        $layout = [GroupLayout]::new().jinit_GroupLayout_1($this)
        $this.setLayout_1($layout)
        $layout.setHorizontalGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGroup_1($layout.createSequentialGroup_0().addComponent_1($this.jLabel1).addPreferredGap_3([LayoutStyle]::ComponentPlacement.RELATED, 15, [JShort]::MAX_VALUE).addComponent_1($this.colorAtActionJButton)))
        $layout.setVerticalGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.BASELINE).addComponent_1($this.jLabel1).addComponent_1($this.colorAtActionJButton)))
    }
    [void] okJButtonActionPerformed_1($evt) {
        $this.update_0()
        $this.getColorAtActionJDialog_0().setVisible_1($false)
    }
    [void] colorAtActionJButtonActionPerformed_1($evt) {
        $this.getColorAtActionJDialog_0().setVisible_1($true)
    }
}

class ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_1 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_1() {
    }
        [object] jinit_ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_1_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_1()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.okJButtonActionPerformed_1($evt)
        }
}

class ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_2 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_2() {
    }
        [object] jinit_ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_2_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_2()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.colorAtActionJButtonActionPerformed_1($evt)
        }
}


