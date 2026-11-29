# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.configuration

class BlankModuleConfigurationJPanel : JPanel {
    [object] $jLabel1 = $null

    [void] initFields_BlankModuleConfigurationJPanel() {
    }
    [object] jinit_BlankModuleConfigurationJPanel_0() {
        $this.jinit_JPanel_0()
        $this.initFields_BlankModuleConfigurationJPanel()
        $this.initComponents_0()
        return $this
    }
    [void] initComponents_0() {
        $this.jLabel1 = [JLabel]::new().jinit_JLabel_0()
        $this.jLabel1.setText_1('No Configuration Available')
        $layout = [GroupLayout]::new().jinit_GroupLayout_1($this)
        $this.setLayout_1($layout)
        $layout.setHorizontalGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGroup_2([GroupLayout]::Alignment.TRAILING, $layout.createSequentialGroup_0().addContainerGap_2(231, [JShort]::MAX_VALUE).addComponent_1($this.jLabel1).addGap_3(225, 225, 225)))
        $layout.setVerticalGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGroup_1($layout.createSequentialGroup_0().addContainerGap_0().addComponent_1($this.jLabel1).addContainerGap_2(362, [JShort]::MAX_VALUE)))
    }
}


