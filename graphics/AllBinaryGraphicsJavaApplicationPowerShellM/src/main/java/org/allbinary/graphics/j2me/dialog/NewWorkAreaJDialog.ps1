# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.dialog

class NewWorkAreaJDialog : JDialog {
    [object] $parent = $null
    [object] $dimension = $null
    [object] $xSizeJTextField = $null
    [object] $ySizeJTextField = $null
    [object] $nameJTextField = $null

    [void] initFields_NewWorkAreaJDialog() {
    }
    [object] jinit_NewWorkAreaJDialog_4($parent_l, $modal, $dimension_l, $newName) {
        $this.jinit_JDialog_2($parent_l, $modal)
        $this.initFields_NewWorkAreaJDialog()
        try {
            $this.initComponents_0()
            $this.parent = $parent_l
            $this.xSizeJTextField = [JTextField]::new().jinit_JTextField_1('12')
            $this.ySizeJTextField = [JTextField]::new().jinit_JTextField_1('12')
            $this.nameJTextField = [JTextField]::new().jinit_JTextField_1($newName)
            $this.dimension = $dimension_l
            $submitButton = [JButton]::new().jinit_JButton_1('Ok')
            $submitButton.addActionListener_1([NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_init_1]::new().jinit_NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_init_1_1($this))
            $this.setSize_2(150, 100)
            $this.getContentPane_0().setLayout_1([GridLayout]::new().jinit_GridLayout_2(5, 2))
            $this.getContentPane_0().add_1([JLabel]::new().jinit_JLabel_1('Please enter'))
            $this.getContentPane_0().add_1([JLabel]::new().jinit_JLabel_1(' the size.'))
            $this.getContentPane_0().add_1([JLabel]::new().jinit_JLabel_1('Name:'))
            $this.getContentPane_0().add_1($this.nameJTextField)
            $this.getContentPane_0().add_1([JLabel]::new().jinit_JLabel_1('X: '))
            $this.getContentPane_0().add_1($this.xSizeJTextField)
            $this.getContentPane_0().add_1([JLabel]::new().jinit_JLabel_1('Y: '))
            $this.getContentPane_0().add_1($this.ySizeJTextField)
            $this.getContentPane_0().add_1($submitButton)
            $this.show_0()
        } catch {
            $jcaughtN77218 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN77218, [Exception])) {
                $e = $jcaughtN77218
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN77218
            }
        }
        return $this
    }
    [void] disposeNewDialog_0() {
        try {
            $canvasWidth = $this.xSizeJTextField.getText_0()
            $canvasHeight = $this.ySizeJTextField.getText_0()
            $newName = $this.nameJTextField.getText_0()
            if (([JR]::isNull($newName))) {
                throw [JR]::throwable([GraphicsException]::new().jinit_GraphicsException_3('No Name', $this, 'disposeNewDialog'))
            }
            $workAreaJPanel = [WorkAreaJPanel]::new().jinit_WorkAreaJPanel_4($newName, $this.dimension, $canvasWidth.intValue_0(), $canvasHeight.intValue_0())
            $workAreaJPanel.setLayout_1([GridLayout]::new().jinit_GridLayout_2(1, 1))
            $this.parent.add_1($workAreaJPanel)
            $this.dispose_0()
        } catch {
            $jcaughtN78108 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN78108, [Exception])) {
                $e = $jcaughtN78108
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN78108
            }
        }
    }
    [void] initComponents_0() {
        $this.addWindowListener_1([NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_initComponents_1]::new().jinit_NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_initComponents_1_1($this))
        $this.pack_0()
    }
    [void] closeDialog_1($evt) {
        $this.setVisible_1($false)
        $this.dispose_0()
    }
    static [void] main_1($args_) {
        try {
            [NewWorkAreaJDialog]::new().jinit_NewWorkAreaJDialog_4([MyFrame]::new().jinit_MyFrame_0(), $true, [Dimension]::new().jinit_Dimension_2(100, 100), 'testing').show_0()
        } catch {
            $jcaughtN78777 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN78777, [Exception])) {
                $e = $jcaughtN78777
            } else {
                throw $jcaughtN78777
            }
        }
    }
}

class NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_init_1 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_init_1() {
    }
        [object] jinit_NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_init_1_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_init_1()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            try {
                $this.jouter.disposeNewDialog_0()
            } catch {
                $jcaughtN79035 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN79035, [Exception])) {
                    $e = $jcaughtN79035
                } else {
                    throw $jcaughtN79035
                }
            }
        }
}

class NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_initComponents_1 : WindowAdapter {
    [object] $jouter = $null

    [void] initFields_NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_initComponents_1() {
    }
        [object] jinit_NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_initComponents_1_1($jouter_l) {
            $this.jinit_WindowAdapter_0()
            $this.initFields_NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_initComponents_1()
            $this.jouter = $jouter_l
            return $this
        }
        [void] windowClosing_1($evt) {
            $this.jouter.closeDialog_1($evt)
        }
}


