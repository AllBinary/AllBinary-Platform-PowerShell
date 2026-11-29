# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.workarea.tools

class ToolJPanel : JPanel {
    [object] $arcJButton = $null
    [object] $charJButton = $null
    [object] $colorJList = $null
    [object] $colorJPanel = $null
    [object] $dottedArcJButton = $null
    [object] $dottedFillArcJButton = $null
    [object] $dottedFillRectJButton = $null
    [object] $dottedFillRountRectJButton = $null
    [object] $dottedLineJButton = $null
    [object] $dottedRectButton = $null
    [object] $fillArcJButton = $null
    [object] $fillRectJButton = $null
    [object] $fillRoundRectJButton = $null
    [object] $imageJButton = $null
    [object] $lineJButton = $null
    [object] $rectJButton = $null
    [object] $roundRectJButton = $null
    [object] $stringJButton = $null

    [void] initFields_ToolJPanel() {
    }
    [object] jinit_ToolJPanel_0() {
        $this.jinit_JPanel_0()
        $this.initFields_ToolJPanel()
        $this.initComponents_0()
        return $this
    }
    [void] initComponents_0() {
        $this.lineJButton = [JButton]::new().jinit_JButton_0()
        $this.rectJButton = [JButton]::new().jinit_JButton_0()
        $this.arcJButton = [JButton]::new().jinit_JButton_0()
        $this.stringJButton = [JButton]::new().jinit_JButton_0()
        $this.charJButton = [JButton]::new().jinit_JButton_0()
        $this.roundRectJButton = [JButton]::new().jinit_JButton_0()
        $this.imageJButton = [JButton]::new().jinit_JButton_0()
        $this.fillArcJButton = [JButton]::new().jinit_JButton_0()
        $this.fillRectJButton = [JButton]::new().jinit_JButton_0()
        $this.fillRoundRectJButton = [JButton]::new().jinit_JButton_0()
        $this.dottedLineJButton = [JButton]::new().jinit_JButton_0()
        $this.dottedRectButton = [JButton]::new().jinit_JButton_0()
        $this.dottedArcJButton = [JButton]::new().jinit_JButton_0()
        $this.dottedFillRectJButton = [JButton]::new().jinit_JButton_0()
        $this.dottedFillArcJButton = [JButton]::new().jinit_JButton_0()
        $this.dottedFillRountRectJButton = [JButton]::new().jinit_JButton_0()
        $this.colorJPanel = [JPanel]::new().jinit_JPanel_0()
        $this.colorJList = [JList]::new().jinit_JList_0()
        $this.setLayout_1([GridLayout]::new().jinit_GridLayout_2(17, 1))
        $this.lineJButton.setFont_1([Font]::new().jinit_Font_3('Dialog', 0, 10))
        $this.lineJButton.setText_1([LinesGraphicItem]::getStaticName_0())
        $this.lineJButton.addMouseListener_1([ToolJPanel_ToolJPanel_Anon_initComponents_1]::new().jinit_ToolJPanel_ToolJPanel_Anon_initComponents_1_1($this))
        $this.add_1($this.lineJButton)
        $this.rectJButton.setFont_1([Font]::new().jinit_Font_3('Dialog', 0, 10))
        $this.rectJButton.setText_1('Rect')
        $this.rectJButton.addMouseListener_1([ToolJPanel_ToolJPanel_Anon_initComponents_2]::new().jinit_ToolJPanel_ToolJPanel_Anon_initComponents_2_1($this))
        $this.add_1($this.rectJButton)
        $this.arcJButton.setFont_1([Font]::new().jinit_Font_3('Dialog', 0, 10))
        $this.arcJButton.setText_1('Arc')
        $this.arcJButton.addMouseListener_1([ToolJPanel_ToolJPanel_Anon_initComponents_3]::new().jinit_ToolJPanel_ToolJPanel_Anon_initComponents_3_1($this))
        $this.add_1($this.arcJButton)
        $this.stringJButton.setFont_1([Font]::new().jinit_Font_3('Dialog', 0, 10))
        $this.stringJButton.setText_1('String')
        $this.stringJButton.addMouseListener_1([ToolJPanel_ToolJPanel_Anon_initComponents_4]::new().jinit_ToolJPanel_ToolJPanel_Anon_initComponents_4_1($this))
        $this.add_1($this.stringJButton)
        $this.charJButton.setFont_1([Font]::new().jinit_Font_3('Dialog', 0, 10))
        $this.charJButton.setText_1('Char')
        $this.charJButton.addMouseListener_1([ToolJPanel_ToolJPanel_Anon_initComponents_5]::new().jinit_ToolJPanel_ToolJPanel_Anon_initComponents_5_1($this))
        $this.add_1($this.charJButton)
        $this.roundRectJButton.setFont_1([Font]::new().jinit_Font_3('Dialog', 0, 10))
        $this.roundRectJButton.setText_1('Round Rect')
        $this.roundRectJButton.addMouseListener_1([ToolJPanel_ToolJPanel_Anon_initComponents_6]::new().jinit_ToolJPanel_ToolJPanel_Anon_initComponents_6_1($this))
        $this.add_1($this.roundRectJButton)
        $this.imageJButton.setFont_1([Font]::new().jinit_Font_3('Dialog', 0, 10))
        $this.imageJButton.setText_1('Image')
        $this.imageJButton.addMouseListener_1([ToolJPanel_ToolJPanel_Anon_initComponents_7]::new().jinit_ToolJPanel_ToolJPanel_Anon_initComponents_7_1($this))
        $this.add_1($this.imageJButton)
        $this.fillArcJButton.setFont_1([Font]::new().jinit_Font_3('Dialog', 0, 10))
        $this.fillArcJButton.setText_1('Fill Arc')
        $this.fillArcJButton.addMouseListener_1([ToolJPanel_ToolJPanel_Anon_initComponents_8]::new().jinit_ToolJPanel_ToolJPanel_Anon_initComponents_8_1($this))
        $this.add_1($this.fillArcJButton)
        $this.fillRectJButton.setFont_1([Font]::new().jinit_Font_3('Dialog', 0, 10))
        $this.fillRectJButton.setText_1('Fill Rect')
        $this.fillRectJButton.addMouseListener_1([ToolJPanel_ToolJPanel_Anon_initComponents_9]::new().jinit_ToolJPanel_ToolJPanel_Anon_initComponents_9_1($this))
        $this.add_1($this.fillRectJButton)
        $this.fillRoundRectJButton.setFont_1([Font]::new().jinit_Font_3('Dialog', 0, 10))
        $this.fillRoundRectJButton.setText_1('Fill Rnd Rect')
        $this.fillRoundRectJButton.addMouseListener_1([ToolJPanel_ToolJPanel_Anon_initComponents_10]::new().jinit_ToolJPanel_ToolJPanel_Anon_initComponents_10_1($this))
        $this.add_1($this.fillRoundRectJButton)
        $this.dottedLineJButton.setFont_1([Font]::new().jinit_Font_3('Dialog', 0, 10))
        $this.dottedLineJButton.setText_1('Dot Line')
        $this.dottedLineJButton.addMouseListener_1([ToolJPanel_ToolJPanel_Anon_initComponents_11]::new().jinit_ToolJPanel_ToolJPanel_Anon_initComponents_11_1($this))
        $this.add_1($this.dottedLineJButton)
        $this.dottedRectButton.setFont_1([Font]::new().jinit_Font_3('Dialog', 0, 10))
        $this.dottedRectButton.setText_1('Dot Rect')
        $this.dottedRectButton.addMouseListener_1([ToolJPanel_ToolJPanel_Anon_initComponents_12]::new().jinit_ToolJPanel_ToolJPanel_Anon_initComponents_12_1($this))
        $this.add_1($this.dottedRectButton)
        $this.dottedArcJButton.setFont_1([Font]::new().jinit_Font_3('Dialog', 0, 10))
        $this.dottedArcJButton.setText_1('Dot Arc')
        $this.dottedArcJButton.addMouseListener_1([ToolJPanel_ToolJPanel_Anon_initComponents_13]::new().jinit_ToolJPanel_ToolJPanel_Anon_initComponents_13_1($this))
        $this.add_1($this.dottedArcJButton)
        $this.dottedFillRectJButton.setFont_1([Font]::new().jinit_Font_3('Dialog', 0, 10))
        $this.dottedFillRectJButton.setText_1('Dot Fill Rect')
        $this.dottedFillRectJButton.addMouseListener_1([ToolJPanel_ToolJPanel_Anon_initComponents_14]::new().jinit_ToolJPanel_ToolJPanel_Anon_initComponents_14_1($this))
        $this.add_1($this.dottedFillRectJButton)
        $this.dottedFillArcJButton.setFont_1([Font]::new().jinit_Font_3('Dialog', 0, 10))
        $this.dottedFillArcJButton.setText_1('Dot Fill Arc')
        $this.dottedFillArcJButton.addMouseListener_1([ToolJPanel_ToolJPanel_Anon_initComponents_15]::new().jinit_ToolJPanel_ToolJPanel_Anon_initComponents_15_1($this))
        $this.add_1($this.dottedFillArcJButton)
        $this.dottedFillRountRectJButton.setFont_1([Font]::new().jinit_Font_3('Dialog', 0, 10))
        $this.dottedFillRountRectJButton.setText_1('Dot Fill Rnd Rect')
        $this.dottedFillRountRectJButton.addMouseListener_1([ToolJPanel_ToolJPanel_Anon_initComponents_16]::new().jinit_ToolJPanel_ToolJPanel_Anon_initComponents_16_1($this))
        $this.add_1($this.dottedFillRountRectJButton)
        $this.colorJPanel.setLayout_1([GridLayout]::new().jinit_GridLayout_2(1, 1))
        $this.colorJPanel.add_1($this.colorJList)
        $this.add_1($this.colorJPanel)
    }
    [void] dottedFillRountRectJButtonMousePressed_1($evt) {
        [ToolFactory]::getInstance_0().setSelectedTool_1($this.dottedFillRountRectJButton.getText_0())
    }
    [void] dottedFillArcJButtonMousePressed_1($evt) {
        [ToolFactory]::getInstance_0().setSelectedTool_1($this.dottedFillArcJButton.getText_0())
    }
    [void] dottedFillRectJButtonMousePressed_1($evt) {
        [ToolFactory]::getInstance_0().setSelectedTool_1($this.dottedFillRectJButton.getText_0())
    }
    [void] dottedArcJButtonMousePressed_1($evt) {
        [ToolFactory]::getInstance_0().setSelectedTool_1($this.dottedArcJButton.getText_0())
    }
    [void] dottedRectButtonMousePressed_1($evt) {
        [ToolFactory]::getInstance_0().setSelectedTool_1($this.dottedRectButton.getText_0())
    }
    [void] dottedLineJButtonMousePressed_1($evt) {
        [ToolFactory]::getInstance_0().setSelectedTool_1($this.dottedLineJButton.getText_0())
    }
    [void] fillRoundRectJButtonMousePressed_1($evt) {
        [ToolFactory]::getInstance_0().setSelectedTool_1($this.fillRoundRectJButton.getText_0())
    }
    [void] fillRectJButtonMousePressed_1($evt) {
        [ToolFactory]::getInstance_0().setSelectedTool_1($this.fillRectJButton.getText_0())
    }
    [void] fillArcJButtonMousePressed_1($evt) {
        [ToolFactory]::getInstance_0().setSelectedTool_1($this.fillArcJButton.getText_0())
    }
    [void] imageJButtonMousePressed_1($evt) {
        [ToolFactory]::getInstance_0().setSelectedTool_1($this.imageJButton.getText_0())
    }
    [void] roundRectJButtonMousePressed_1($evt) {
        [ToolFactory]::getInstance_0().setSelectedTool_1($this.roundRectJButton.getText_0())
    }
    [void] charJButtonMousePressed_1($evt) {
        [ToolFactory]::getInstance_0().setSelectedTool_1($this.charJButton.getText_0())
    }
    [void] stringJButtonMousePressed_1($evt) {
        [ToolFactory]::getInstance_0().setSelectedTool_1($this.stringJButton.getText_0())
    }
    [void] arcJButtonMousePressed_1($evt) {
        [ToolFactory]::getInstance_0().setSelectedTool_1($this.arcJButton.getText_0())
    }
    [void] rectJButtonMouseClicked_1($evt) {
        [ToolFactory]::getInstance_0().setSelectedTool_1($this.rectJButton.getText_0())
    }
    [void] lineJButtonMouseClicked_1($evt) {
        [ToolFactory]::getInstance_0().setSelectedTool_1($this.lineJButton.getText_0())
    }
}

class ToolJPanel_ToolJPanel_Anon_initComponents_1 : MouseAdapter {
    [object] $jouter = $null

    [void] initFields_ToolJPanel_ToolJPanel_Anon_initComponents_1() {
    }
        [object] jinit_ToolJPanel_ToolJPanel_Anon_initComponents_1_1($jouter_l) {
            $this.jinit_MouseAdapter_0()
            $this.initFields_ToolJPanel_ToolJPanel_Anon_initComponents_1()
            $this.jouter = $jouter_l
            return $this
        }
        [void] mouseClicked_1($evt) {
            $this.jouter.lineJButtonMouseClicked_1($evt)
        }
}

class ToolJPanel_ToolJPanel_Anon_initComponents_2 : MouseAdapter {
    [object] $jouter = $null

    [void] initFields_ToolJPanel_ToolJPanel_Anon_initComponents_2() {
    }
        [object] jinit_ToolJPanel_ToolJPanel_Anon_initComponents_2_1($jouter_l) {
            $this.jinit_MouseAdapter_0()
            $this.initFields_ToolJPanel_ToolJPanel_Anon_initComponents_2()
            $this.jouter = $jouter_l
            return $this
        }
        [void] mouseClicked_1($evt) {
            $this.jouter.rectJButtonMouseClicked_1($evt)
        }
}

class ToolJPanel_ToolJPanel_Anon_initComponents_3 : MouseAdapter {
    [object] $jouter = $null

    [void] initFields_ToolJPanel_ToolJPanel_Anon_initComponents_3() {
    }
        [object] jinit_ToolJPanel_ToolJPanel_Anon_initComponents_3_1($jouter_l) {
            $this.jinit_MouseAdapter_0()
            $this.initFields_ToolJPanel_ToolJPanel_Anon_initComponents_3()
            $this.jouter = $jouter_l
            return $this
        }
        [void] mousePressed_1($evt) {
            $this.jouter.arcJButtonMousePressed_1($evt)
        }
}

class ToolJPanel_ToolJPanel_Anon_initComponents_4 : MouseAdapter {
    [object] $jouter = $null

    [void] initFields_ToolJPanel_ToolJPanel_Anon_initComponents_4() {
    }
        [object] jinit_ToolJPanel_ToolJPanel_Anon_initComponents_4_1($jouter_l) {
            $this.jinit_MouseAdapter_0()
            $this.initFields_ToolJPanel_ToolJPanel_Anon_initComponents_4()
            $this.jouter = $jouter_l
            return $this
        }
        [void] mousePressed_1($evt) {
            $this.jouter.stringJButtonMousePressed_1($evt)
        }
}

class ToolJPanel_ToolJPanel_Anon_initComponents_5 : MouseAdapter {
    [object] $jouter = $null

    [void] initFields_ToolJPanel_ToolJPanel_Anon_initComponents_5() {
    }
        [object] jinit_ToolJPanel_ToolJPanel_Anon_initComponents_5_1($jouter_l) {
            $this.jinit_MouseAdapter_0()
            $this.initFields_ToolJPanel_ToolJPanel_Anon_initComponents_5()
            $this.jouter = $jouter_l
            return $this
        }
        [void] mousePressed_1($evt) {
            $this.jouter.charJButtonMousePressed_1($evt)
        }
}

class ToolJPanel_ToolJPanel_Anon_initComponents_6 : MouseAdapter {
    [object] $jouter = $null

    [void] initFields_ToolJPanel_ToolJPanel_Anon_initComponents_6() {
    }
        [object] jinit_ToolJPanel_ToolJPanel_Anon_initComponents_6_1($jouter_l) {
            $this.jinit_MouseAdapter_0()
            $this.initFields_ToolJPanel_ToolJPanel_Anon_initComponents_6()
            $this.jouter = $jouter_l
            return $this
        }
        [void] mousePressed_1($evt) {
            $this.jouter.roundRectJButtonMousePressed_1($evt)
        }
}

class ToolJPanel_ToolJPanel_Anon_initComponents_7 : MouseAdapter {
    [object] $jouter = $null

    [void] initFields_ToolJPanel_ToolJPanel_Anon_initComponents_7() {
    }
        [object] jinit_ToolJPanel_ToolJPanel_Anon_initComponents_7_1($jouter_l) {
            $this.jinit_MouseAdapter_0()
            $this.initFields_ToolJPanel_ToolJPanel_Anon_initComponents_7()
            $this.jouter = $jouter_l
            return $this
        }
        [void] mousePressed_1($evt) {
            $this.jouter.imageJButtonMousePressed_1($evt)
        }
}

class ToolJPanel_ToolJPanel_Anon_initComponents_8 : MouseAdapter {
    [object] $jouter = $null

    [void] initFields_ToolJPanel_ToolJPanel_Anon_initComponents_8() {
    }
        [object] jinit_ToolJPanel_ToolJPanel_Anon_initComponents_8_1($jouter_l) {
            $this.jinit_MouseAdapter_0()
            $this.initFields_ToolJPanel_ToolJPanel_Anon_initComponents_8()
            $this.jouter = $jouter_l
            return $this
        }
        [void] mousePressed_1($evt) {
            $this.jouter.fillArcJButtonMousePressed_1($evt)
        }
}

class ToolJPanel_ToolJPanel_Anon_initComponents_9 : MouseAdapter {
    [object] $jouter = $null

    [void] initFields_ToolJPanel_ToolJPanel_Anon_initComponents_9() {
    }
        [object] jinit_ToolJPanel_ToolJPanel_Anon_initComponents_9_1($jouter_l) {
            $this.jinit_MouseAdapter_0()
            $this.initFields_ToolJPanel_ToolJPanel_Anon_initComponents_9()
            $this.jouter = $jouter_l
            return $this
        }
        [void] mousePressed_1($evt) {
            $this.jouter.fillRectJButtonMousePressed_1($evt)
        }
}

class ToolJPanel_ToolJPanel_Anon_initComponents_10 : MouseAdapter {
    [object] $jouter = $null

    [void] initFields_ToolJPanel_ToolJPanel_Anon_initComponents_10() {
    }
        [object] jinit_ToolJPanel_ToolJPanel_Anon_initComponents_10_1($jouter_l) {
            $this.jinit_MouseAdapter_0()
            $this.initFields_ToolJPanel_ToolJPanel_Anon_initComponents_10()
            $this.jouter = $jouter_l
            return $this
        }
        [void] mousePressed_1($evt) {
            $this.jouter.fillRoundRectJButtonMousePressed_1($evt)
        }
}

class ToolJPanel_ToolJPanel_Anon_initComponents_11 : MouseAdapter {
    [object] $jouter = $null

    [void] initFields_ToolJPanel_ToolJPanel_Anon_initComponents_11() {
    }
        [object] jinit_ToolJPanel_ToolJPanel_Anon_initComponents_11_1($jouter_l) {
            $this.jinit_MouseAdapter_0()
            $this.initFields_ToolJPanel_ToolJPanel_Anon_initComponents_11()
            $this.jouter = $jouter_l
            return $this
        }
        [void] mousePressed_1($evt) {
            $this.jouter.dottedLineJButtonMousePressed_1($evt)
        }
}

class ToolJPanel_ToolJPanel_Anon_initComponents_12 : MouseAdapter {
    [object] $jouter = $null

    [void] initFields_ToolJPanel_ToolJPanel_Anon_initComponents_12() {
    }
        [object] jinit_ToolJPanel_ToolJPanel_Anon_initComponents_12_1($jouter_l) {
            $this.jinit_MouseAdapter_0()
            $this.initFields_ToolJPanel_ToolJPanel_Anon_initComponents_12()
            $this.jouter = $jouter_l
            return $this
        }
        [void] mousePressed_1($evt) {
            $this.jouter.dottedRectButtonMousePressed_1($evt)
        }
}

class ToolJPanel_ToolJPanel_Anon_initComponents_13 : MouseAdapter {
    [object] $jouter = $null

    [void] initFields_ToolJPanel_ToolJPanel_Anon_initComponents_13() {
    }
        [object] jinit_ToolJPanel_ToolJPanel_Anon_initComponents_13_1($jouter_l) {
            $this.jinit_MouseAdapter_0()
            $this.initFields_ToolJPanel_ToolJPanel_Anon_initComponents_13()
            $this.jouter = $jouter_l
            return $this
        }
        [void] mousePressed_1($evt) {
            $this.jouter.dottedArcJButtonMousePressed_1($evt)
        }
}

class ToolJPanel_ToolJPanel_Anon_initComponents_14 : MouseAdapter {
    [object] $jouter = $null

    [void] initFields_ToolJPanel_ToolJPanel_Anon_initComponents_14() {
    }
        [object] jinit_ToolJPanel_ToolJPanel_Anon_initComponents_14_1($jouter_l) {
            $this.jinit_MouseAdapter_0()
            $this.initFields_ToolJPanel_ToolJPanel_Anon_initComponents_14()
            $this.jouter = $jouter_l
            return $this
        }
        [void] mousePressed_1($evt) {
            $this.jouter.dottedFillRectJButtonMousePressed_1($evt)
        }
}

class ToolJPanel_ToolJPanel_Anon_initComponents_15 : MouseAdapter {
    [object] $jouter = $null

    [void] initFields_ToolJPanel_ToolJPanel_Anon_initComponents_15() {
    }
        [object] jinit_ToolJPanel_ToolJPanel_Anon_initComponents_15_1($jouter_l) {
            $this.jinit_MouseAdapter_0()
            $this.initFields_ToolJPanel_ToolJPanel_Anon_initComponents_15()
            $this.jouter = $jouter_l
            return $this
        }
        [void] mousePressed_1($evt) {
            $this.jouter.dottedFillArcJButtonMousePressed_1($evt)
        }
}

class ToolJPanel_ToolJPanel_Anon_initComponents_16 : MouseAdapter {
    [object] $jouter = $null

    [void] initFields_ToolJPanel_ToolJPanel_Anon_initComponents_16() {
    }
        [object] jinit_ToolJPanel_ToolJPanel_Anon_initComponents_16_1($jouter_l) {
            $this.jinit_MouseAdapter_0()
            $this.initFields_ToolJPanel_ToolJPanel_Anon_initComponents_16()
            $this.jouter = $jouter_l
            return $this
        }
        [void] mousePressed_1($evt) {
            $this.jouter.dottedFillRountRectJButtonMousePressed_1($evt)
        }
}


