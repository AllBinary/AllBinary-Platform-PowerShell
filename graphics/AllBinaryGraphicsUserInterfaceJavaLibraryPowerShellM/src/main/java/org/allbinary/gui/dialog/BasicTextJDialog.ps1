# Generated Code Do Not Modify
# package org.allbinary.gui.dialog

class BasicTextJDialog : JDialog {
    [object] $closeListenerInterface = $null
    [object] $jButton1 = $null
    [object] $textJLabel = $null

    [void] initFields_BasicTextJDialog() {
    }
    [object] jinit_BasicTextJDialog_3($parent, $modal, $text) {
        $this.jinit_JDialog_2($parent, $modal)
        $this.initFields_BasicTextJDialog()
        $this.initComponents_0()
        $this.setText_1($text)
        return $this
    }
    [void] setText_1($text) {
        $this.textJLabel.setText_1($text)
    }
    [void] addCloseListener_1($closeListenerInterface_l) {
        $this.closeListenerInterface = $closeListenerInterface_l
    }
    [object] jinit_BasicTextJDialog_1($text) {
        $this.jinit_JDialog_0()
        $this.initFields_BasicTextJDialog()
        $this.initComponents_0()
        $this.textJLabel.setText_1($text)
        return $this
    }
    [void] initComponents_0() {
        $this.jButton1 = [JButton]::new().jinit_JButton_0()
        $this.textJLabel = [JLabel]::new().jinit_JLabel_0()
        $this.setDefaultCloseOperation_1([WindowConstants]::DISPOSE_ON_CLOSE)
        $this.jButton1.setText_1('OK')
        $this.jButton1.addActionListener_1([BasicTextJDialog_BasicTextJDialog_Anon_initComponents_1]::new().jinit_BasicTextJDialog_BasicTextJDialog_Anon_initComponents_1_1($this))
        $this.textJLabel.setText_1('No Text Set')
        $layout = [GroupLayout]::new().jinit_GroupLayout_1($this.getContentPane_0())
        $this.getContentPane_0().setLayout_1($layout)
        $layout.setHorizontalGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGroup_1($layout.createSequentialGroup_0().addGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGroup_1($layout.createSequentialGroup_0().addGap_3(80, 80, 80).addComponent_1($this.jButton1)).addGroup_1($layout.createSequentialGroup_0().addContainerGap_0().addComponent_4($this.textJLabel, [GroupLayout]::DEFAULT_SIZE, 184, [JShort]::MAX_VALUE))).addContainerGap_0()))
        $layout.setVerticalGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGroup_1($layout.createSequentialGroup_0().addGap_3(20, 20, 20).addComponent_4($this.textJLabel, [GroupLayout]::PREFERRED_SIZE, 20, [GroupLayout]::PREFERRED_SIZE).addGap_3(30, 30, 30).addComponent_1($this.jButton1)))
        $this.pack_0()
    }
    [void] jButton1ActionPerformed_1($evt) {
        $this.setVisible_1($false)
        if ((-not [JR]::isNull($this.closeListenerInterface))) {
            $this.closeListenerInterface.onClose_0()
        }
    }
    static [void] main_1($args_) {
        [EventQueue]::invokeLater_1([BasicTextJDialog_BasicTextJDialog_Anon_main_1]::new().jinit_BasicTextJDialog_BasicTextJDialog_Anon_main_1_0())
    }
}

class BasicTextJDialog_BasicTextJDialog_Anon_initComponents_1 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_BasicTextJDialog_BasicTextJDialog_Anon_initComponents_1() {
    }
        [object] jinit_BasicTextJDialog_BasicTextJDialog_Anon_initComponents_1_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_BasicTextJDialog_BasicTextJDialog_Anon_initComponents_1()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.jButton1ActionPerformed_1($evt)
        }
}

class BasicTextJDialog_BasicTextJDialog_Anon_main_1 : ARunnable {

    [void] initFields_BasicTextJDialog_BasicTextJDialog_Anon_main_1() {
    }
        [object] jinit_BasicTextJDialog_BasicTextJDialog_Anon_main_1_0() {
            $this.jinit_ARunnable_0()
            $this.initFields_BasicTextJDialog_BasicTextJDialog_Anon_main_1()
            return $this
        }
        [void] run_0() {
            [BasicTextJDialog]::new().jinit_BasicTextJDialog_3([JFrame]::new().jinit_JFrame_0(), $true, 'Test').setVisible_1($true)
        }
}


