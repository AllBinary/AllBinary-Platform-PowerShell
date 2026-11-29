# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.workarea.properties

class PropertiesJPanel : JPanel {
    [object] $rotateJButton = $null
    [object] $copyVerticalJButton = $null
    [object] $leftJButton = $null
    [object] $rotateJPanel = $null
    [object] $angleJTextField = $null
    [object] $workAreaPropertiesJPanel = $null
    [object] $modifierJPanel = $null
    [object] $upJButton = $null
    [object] $jPanel8 = $null
    [object] $downJButton = $null
    [object] $jPanel7 = $null
    [object] $rightJButton = $null
    [object] $copyHorizontalJButton = $null

    [void] initFields_PropertiesJPanel() {
    }
    [object] jinit_PropertiesJPanel_0() {
        $this.jinit_JPanel_0()
        $this.initFields_PropertiesJPanel()
        $this.initComponents_0()
        return $this
    }
    [void] set_1($panel) {
        $this.workAreaPropertiesJPanel.add_1($panel)
        $this.repaint_0()
    }
    [void] initComponents_0() {
        $this.workAreaPropertiesJPanel = [JPanel]::new().jinit_JPanel_0()
        $this.modifierJPanel = [JPanel]::new().jinit_JPanel_0()
        $this.copyVerticalJButton = [JButton]::new().jinit_JButton_0()
        $this.copyHorizontalJButton = [JButton]::new().jinit_JButton_0()
        $this.rotateJPanel = [JPanel]::new().jinit_JPanel_0()
        $this.rotateJButton = [JButton]::new().jinit_JButton_0()
        $this.angleJTextField = [JTextField]::new().jinit_JTextField_0()
        $this.jPanel7 = [JPanel]::new().jinit_JPanel_0()
        $this.upJButton = [JButton]::new().jinit_JButton_0()
        $this.downJButton = [JButton]::new().jinit_JButton_0()
        $this.jPanel8 = [JPanel]::new().jinit_JPanel_0()
        $this.leftJButton = [JButton]::new().jinit_JButton_0()
        $this.rightJButton = [JButton]::new().jinit_JButton_0()
        $this.setLayout_1([GridLayout]::new().jinit_GridLayout_2(2, 1))
        $this.workAreaPropertiesJPanel.setLayout_1([GridLayout]::new().jinit_GridLayout_0())
        $this.add_1($this.workAreaPropertiesJPanel)
        $this.modifierJPanel.setLayout_1([GridLayout]::new().jinit_GridLayout_2(6, 0))
        $this.copyVerticalJButton.setFont_1([Font]::new().jinit_Font_3('Dialog', 0, 10))
        $this.copyVerticalJButton.setText_1('Copy Vertical')
        $this.modifierJPanel.add_1($this.copyVerticalJButton)
        $this.copyHorizontalJButton.setFont_1([Font]::new().jinit_Font_3('Dialog', 0, 10))
        $this.copyHorizontalJButton.setText_1('Copy Horizontal')
        $this.modifierJPanel.add_1($this.copyHorizontalJButton)
        $this.rotateJPanel.setLayout_1([GridLayout]::new().jinit_GridLayout_2(1, 2))
        $this.rotateJButton.setFont_1([Font]::new().jinit_Font_3('Dialog', 0, 10))
        $this.rotateJButton.setText_1('Rotate')
        $this.rotateJPanel.add_1($this.rotateJButton)
        $this.angleJTextField.setText_1('Angle')
        $this.rotateJPanel.add_1($this.angleJTextField)
        $this.modifierJPanel.add_1($this.rotateJPanel)
        $this.jPanel7.setLayout_1([GridLayout]::new().jinit_GridLayout_2(1, 2))
        $this.upJButton.setFont_1([Font]::new().jinit_Font_3('Dialog', 0, 10))
        $this.upJButton.setText_1('Up')
        $this.jPanel7.add_1($this.upJButton)
        $this.downJButton.setFont_1([Font]::new().jinit_Font_3('Dialog', 0, 10))
        $this.downJButton.setText_1('Down')
        $this.jPanel7.add_1($this.downJButton)
        $this.modifierJPanel.add_1($this.jPanel7)
        $this.jPanel8.setLayout_1([GridLayout]::new().jinit_GridLayout_2(1, 2))
        $this.leftJButton.setFont_1([Font]::new().jinit_Font_3('Dialog', 0, 10))
        $this.leftJButton.setText_1('Left')
        $this.jPanel8.add_1($this.leftJButton)
        $this.rightJButton.setFont_1([Font]::new().jinit_Font_3('Dialog', 0, 10))
        $this.rightJButton.setText_1('Right')
        $this.jPanel8.add_1($this.rightJButton)
        $this.modifierJPanel.add_1($this.jPanel8)
        $this.add_1($this.modifierJPanel)
    }
}


