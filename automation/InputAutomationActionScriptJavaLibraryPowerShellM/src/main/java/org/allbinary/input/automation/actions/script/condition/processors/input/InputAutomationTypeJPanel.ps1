# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script.condition.processors.input

class InputAutomationTypeJPanel : JPanel {
    [object] $inputAutomationTypeJComboBox = $null
    [object] $jLabel1 = $null

    [void] initFields_InputAutomationTypeJPanel() {
    }
    [object] jinit_InputAutomationTypeJPanel_0() {
        $this.jinit_JPanel_0()
        $this.initFields_InputAutomationTypeJPanel()
        $this.initComponents_0()
        return $this
    }
    [object] getInputAutomationTypeJComboBox_0() {
        return $this.inputAutomationTypeJComboBox
        return $null
    }
    [void] setInputAutomationTypeJComboBox_1($inputAutomationTypeJComboBox_l) {
        $this.inputAutomationTypeJComboBox = $inputAutomationTypeJComboBox_l
    }
    [void] initComponents_0() {
        $this.inputAutomationTypeJComboBox = [JComboBox]::new().jinit_JComboBox_0()
        $this.jLabel1 = [JLabel]::new().jinit_JLabel_0()
        $this.inputAutomationTypeJComboBox.setModel_1([DefaultComboBoxModel]::new().jinit_DefaultComboBoxModel_1([object[]]@('DirectX', 'DirectX 8', 'Low Level', 'Java Robot')))
        $this.jLabel1.setText_1('Input Type:')
        $layout = [GroupLayout]::new().jinit_GroupLayout_1($this)
        $this.setLayout_1($layout)
        $layout.setHorizontalGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGroup_1($layout.createSequentialGroup_0().addComponent_1($this.jLabel1).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addComponent_4($this.inputAutomationTypeJComboBox, 0, 98, [JShort]::MAX_VALUE)))
        $layout.setVerticalGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.BASELINE).addComponent_1($this.jLabel1).addComponent_4($this.inputAutomationTypeJComboBox, [GroupLayout]::PREFERRED_SIZE, [GroupLayout]::DEFAULT_SIZE, [GroupLayout]::PREFERRED_SIZE)))
    }
}


