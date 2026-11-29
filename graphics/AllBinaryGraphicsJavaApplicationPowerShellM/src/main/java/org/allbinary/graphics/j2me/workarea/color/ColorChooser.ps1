# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.workarea.color

class ColorChooser : JPanel {
    [object] $jColorChooser1 = $null

    [void] initFields_ColorChooser() {
    }
    [object] jinit_ColorChooser_0() {
        $this.jinit_JPanel_0()
        $this.initFields_ColorChooser()
        $this.initComponents_0()
        return $this
    }
    [void] initComponents_0() {
        $this.jColorChooser1 = [JColorChooser]::new().jinit_JColorChooser_0()
        $this.setLayout_1([BorderLayout]::new().jinit_BorderLayout_0())
        $this.add_2($this.jColorChooser1, [BorderLayout]::CENTER)
    }
}


