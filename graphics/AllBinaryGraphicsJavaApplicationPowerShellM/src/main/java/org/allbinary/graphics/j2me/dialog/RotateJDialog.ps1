# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.dialog

class RotateJDialog : JDialog {
    [object] $logUtil = $null
    [object] $hashMap = $null
    [object] $angleIncrementJTextField = $null
    [object] $jButton1 = $null
    [object] $jLabel1 = $null
    [object] $jLabel2 = $null
    [object] $jPanel1 = $null
    [object] $totalRotationJTextField = $null

    [void] initFields_RotateJDialog() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.hashMap = [StdUtil]::getInstance_0().createHashMap_0()
    }
    [object] jinit_RotateJDialog_2($parent, $modal) {
        $this.jinit_JDialog_2($parent, $modal)
        $this.initFields_RotateJDialog()
        $this.initComponents_0()
        return $this
    }
    [void] initComponents_0() {
        $this.angleIncrementJTextField = [JTextField]::new().jinit_JTextField_0()
        $this.jLabel1 = [JLabel]::new().jinit_JLabel_0()
        $this.totalRotationJTextField = [JTextField]::new().jinit_JTextField_0()
        $this.jLabel2 = [JLabel]::new().jinit_JLabel_0()
        $this.jPanel1 = [JPanel]::new().jinit_JPanel_0()
        $this.jButton1 = [JButton]::new().jinit_JButton_0()
        $this.setDefaultCloseOperation_1([WindowConstants]::DISPOSE_ON_CLOSE)
        $this.angleIncrementJTextField.setText_1('36')
        $this.jLabel1.setText_1('Angle Increment:')
        $this.totalRotationJTextField.setText_1('360')
        $this.jLabel2.setText_1('Total Angular Rotation:')
        $this.jButton1.setText_1('OK')
        $this.jButton1.addActionListener_1([RotateJDialog_RotateJDialog_Anon_initComponents_1]::new().jinit_RotateJDialog_RotateJDialog_Anon_initComponents_1_1($this))
        $jPanel1Layout = [GroupLayout]::new().jinit_GroupLayout_1($this.jPanel1)
        $this.jPanel1.setLayout_1($jPanel1Layout)
        $jPanel1Layout.setHorizontalGroup_1($jPanel1Layout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGroup_1($jPanel1Layout.createSequentialGroup_0().addGap_3(62, 62, 62).addComponent_1($this.jButton1).addContainerGap_2(62, [JShort]::MAX_VALUE)))
        $jPanel1Layout.setVerticalGroup_1($jPanel1Layout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addComponent_1($this.jButton1))
        $layout = [GroupLayout]::new().jinit_GroupLayout_1($this.getContentPane_0())
        $this.getContentPane_0().setLayout_1($layout)
        $layout.setHorizontalGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGroup_1($layout.createSequentialGroup_0().addContainerGap_0().addGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.TRAILING).addComponent_1($this.jLabel1).addComponent_1($this.jLabel2)).addPreferredGap_1([LayoutStyle]::ComponentPlacement.UNRELATED).addGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addComponent_5($this.totalRotationJTextField, [GroupLayout]::Alignment.TRAILING, [GroupLayout]::DEFAULT_SIZE, 31, [JShort]::MAX_VALUE).addComponent_5($this.angleIncrementJTextField, [GroupLayout]::Alignment.TRAILING, [GroupLayout]::PREFERRED_SIZE, 31, [GroupLayout]::PREFERRED_SIZE)).addContainerGap_0()).addComponent_5($this.jPanel1, [GroupLayout]::Alignment.TRAILING, [GroupLayout]::DEFAULT_SIZE, [GroupLayout]::DEFAULT_SIZE, [JShort]::MAX_VALUE))
        $layout.setVerticalGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGroup_1($layout.createSequentialGroup_0().addContainerGap_0().addGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.BASELINE).addComponent_4($this.angleIncrementJTextField, [GroupLayout]::PREFERRED_SIZE, [GroupLayout]::DEFAULT_SIZE, [GroupLayout]::PREFERRED_SIZE).addComponent_1($this.jLabel1)).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.BASELINE).addComponent_4($this.totalRotationJTextField, [GroupLayout]::PREFERRED_SIZE, [GroupLayout]::DEFAULT_SIZE, [GroupLayout]::PREFERRED_SIZE).addComponent_1($this.jLabel2)).addPreferredGap_3([LayoutStyle]::ComponentPlacement.RELATED, 16, [JShort]::MAX_VALUE).addComponent_4($this.jPanel1, [GroupLayout]::PREFERRED_SIZE, [GroupLayout]::DEFAULT_SIZE, [GroupLayout]::PREFERRED_SIZE).addContainerGap_0()))
        $this.pack_0()
    }
    [void] jButton1ActionPerformed_1($evt) {
        try {
            $this.hashMap.put_2([JInteger]::valueOf_1(0), [JInteger]::valueOf_1($this.angleIncrementJTextField.getText_0()))
            $this.hashMap.put_2([JInteger]::valueOf_1(1), [JInteger]::valueOf_1($this.totalRotationJTextField.getText_0()))
            ($this.getParent_0()).onHashMap_1($this.hashMap)
            $this.setVisible_1($false)
        } catch {
            $jcaughtN78986 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN78986, [Exception])) {
                $e = $jcaughtN78986
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.putF_3($commonStrings.EXCEPTION, $this, 'jButton1ActionPerformed')
            } else {
                throw $jcaughtN78986
            }
        }
    }
    static [void] main_1($args_) {
        [EventQueue]::invokeLater_1([RotateJDialog_RotateJDialog_Anon_main_1]::new().jinit_RotateJDialog_RotateJDialog_Anon_main_1_0())
    }
}

class RotateJDialog_RotateJDialog_Anon_initComponents_1 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_RotateJDialog_RotateJDialog_Anon_initComponents_1() {
    }
        [object] jinit_RotateJDialog_RotateJDialog_Anon_initComponents_1_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_RotateJDialog_RotateJDialog_Anon_initComponents_1()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.jButton1ActionPerformed_1($evt)
        }
}

class RotateJDialog_RotateJDialog_Anon_main_1 : ARunnable {

    [void] initFields_RotateJDialog_RotateJDialog_Anon_main_1() {
    }
        [object] jinit_RotateJDialog_RotateJDialog_Anon_main_1_0() {
            $this.jinit_ARunnable_0()
            $this.initFields_RotateJDialog_RotateJDialog_Anon_main_1()
            return $this
        }
        [void] run_0() {
            $dialog = [RotateJDialog]::new().jinit_RotateJDialog_2([JFrame]::new().jinit_JFrame_0(), $true)
            $dialog.addWindowListener_1([RotateJDialog_RotateJDialog_Anon_main_1_RotateJDialog_Anon_main_1_Anon_run_1]::new().jinit_RotateJDialog_RotateJDialog_Anon_main_1_RotateJDialog_Anon_main_1_Anon_run_1_0())
            $dialog.setVisible_1($true)
        }
}

class RotateJDialog_RotateJDialog_Anon_main_1_RotateJDialog_Anon_main_1_Anon_run_1 : WindowAdapter {

    [void] initFields_RotateJDialog_RotateJDialog_Anon_main_1_RotateJDialog_Anon_main_1_Anon_run_1() {
    }
            [object] jinit_RotateJDialog_RotateJDialog_Anon_main_1_RotateJDialog_Anon_main_1_Anon_run_1_0() {
                $this.jinit_WindowAdapter_0()
                $this.initFields_RotateJDialog_RotateJDialog_Anon_main_1_RotateJDialog_Anon_main_1_Anon_run_1()
                return $this
            }
            [void] windowClosing_1($e) {
                [JSystem]::exit_1(0)
            }
}


