# Generated Code Do Not Modify
# package org.allbinary.gui.dialog

class FileJDialog : JDialog {
    [object] $logUtil = $null
    [object] $finishedListenerInterface = $null
    [object] $jFileChooser1 = $null

    [void] initFields_FileJDialog() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_FileJDialog_0() {
        $this.jinit_JDialog_0()
        $this.initFields_FileJDialog()
        $this.initComponents_0()
        $this.getJFileChooser1_0().setMultiSelectionEnabled_1($true)
        return $this
    }
    [object] jinit_FileJDialog_2($parent, $modal) {
        $this.jinit_JDialog_2($parent, $modal)
        $this.initFields_FileJDialog()
        $this.initComponents_0()
        $this.getJFileChooser1_0().setMultiSelectionEnabled_1($true)
        return $this
    }
    [void] addFinishedListener_1($finishedListenerInterface_l) {
        $this.finishedListenerInterface = $finishedListenerInterface_l
    }
    [void] initComponents_0() {
        $this.jFileChooser1 = [JFileChooser]::new().jinit_JFileChooser_0()
        $this.setDefaultCloseOperation_1([WindowConstants]::DISPOSE_ON_CLOSE)
        $this.jFileChooser1.addActionListener_1([FileJDialog_FileJDialog_Anon_initComponents_1]::new().jinit_FileJDialog_FileJDialog_Anon_initComponents_1_1($this))
        $layout = [GroupLayout]::new().jinit_GroupLayout_1($this.getContentPane_0())
        $this.getContentPane_0().setLayout_1($layout)
        $layout.setHorizontalGroup_1($layout.createParallelGroup_1([org]::jdesktop.layout.GroupLayout.LEADING).add_2([org]::jdesktop.layout.GroupLayout.TRAILING, $layout.createSequentialGroup_0().addContainerGap_2([org]::jdesktop.layout.GroupLayout.DEFAULT_SIZE, [JShort]::MAX_VALUE).add_4($this.jFileChooser1, [org]::jdesktop.layout.GroupLayout.PREFERRED_SIZE, [org]::jdesktop.layout.GroupLayout.DEFAULT_SIZE, [org]::jdesktop.layout.GroupLayout.PREFERRED_SIZE).addContainerGap_0()))
        $layout.setVerticalGroup_1($layout.createParallelGroup_1([org]::jdesktop.layout.GroupLayout.LEADING).add_1($layout.createSequentialGroup_0().addContainerGap_0().add_4($this.jFileChooser1, [org]::jdesktop.layout.GroupLayout.PREFERRED_SIZE, 357, [org]::jdesktop.layout.GroupLayout.PREFERRED_SIZE).addContainerGap_2([org]::jdesktop.layout.GroupLayout.DEFAULT_SIZE, [JShort]::MAX_VALUE)))
        $this.pack_0()
    }
    [void] jFileChooser1ActionPerformed_1($evt) {
        $this.logUtil.putF_3(('Starting Action Command: ' + [JR]::str($evt.getActionCommand_0())), $this, 'ActionPerformed')
        $files = $this.getJFileChooser1_0().getSelectedFiles_0()
        if (([JR]::eq($evt.getActionCommand_0(), $this.getJFileChooser1_0().CANCEL_SELECTION))) {
            $this.setVisible_1($false)
        }
        if (([JR]::eq($evt.getActionCommand_0(), $this.getJFileChooser1_0().APPROVE_SELECTION))) {
            if (((-not [JR]::isNull($files)) -and ($files.Length -gt 0))) {
                $this.finishedListenerInterface.onFiles_1($files)
            }
        }
    }
    static [void] main_1($args_) {
        [EventQueue]::invokeLater_1([FileJDialog_FileJDialog_Anon_main_1]::new().jinit_FileJDialog_FileJDialog_Anon_main_1_0())
    }
    [object] getJFileChooser1_0() {
        return $this.jFileChooser1
        return $null
    }
    [void] setJFileChooser1_1($jFileChooser1_l) {
        $this.jFileChooser1 = $jFileChooser1_l
    }
}

class FileJDialog_FileJDialog_Anon_initComponents_1 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_FileJDialog_FileJDialog_Anon_initComponents_1() {
    }
        [object] jinit_FileJDialog_FileJDialog_Anon_initComponents_1_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_FileJDialog_FileJDialog_Anon_initComponents_1()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.jFileChooser1ActionPerformed_1($evt)
        }
}

class FileJDialog_FileJDialog_Anon_main_1 : ARunnable {

    [void] initFields_FileJDialog_FileJDialog_Anon_main_1() {
    }
        [object] jinit_FileJDialog_FileJDialog_Anon_main_1_0() {
            $this.jinit_ARunnable_0()
            $this.initFields_FileJDialog_FileJDialog_Anon_main_1()
            return $this
        }
        [void] run_0() {
            [FileJDialog]::new().jinit_FileJDialog_2([JFrame]::new().jinit_JFrame_0(), $true).setVisible_1($true)
        }
}


