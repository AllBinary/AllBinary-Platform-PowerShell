# Generated Code Do Not Modify
# package org.allbinary.image.gui

class MirrorImageJPanel : JPanel {
    static [string] $jinterfaces = ' ImageProcessorInputCompositeInterface '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $imageStrings = $null
    [object] $imageProcessorInput = $null
    [object] $result = $null
    [object] $buttonGroup = $null
    [object] $generateJButton = $null
    [object] $horizontalJCheckBox = $null
    [object] $jLabel2 = $null
    [object] $jLayeredPane1 = $null
    [object] $jPanel1 = $null
    [object] $jPanel2 = $null
    [object] $jPanel3 = $null
    [object] $renameJRadioButton = $null
    [object] $verticleJCheckBox = $null
    [object] $writeOverOriginalJRadioButton = $null

    [void] initFields_MirrorImageJPanel() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.imageStrings = [ImageStrings]::getInstance_0()
    }
    [object] jinit_MirrorImageJPanel_1($imageProcessorInput_l) {
        $this.jinit_JPanel_0()
        $this.initFields_MirrorImageJPanel()
        $this.logUtil.putF_3('Starting', $this, $this.commonStrings.CONSTRUCTOR)
        $this.initComponents_0()
        $this.imageProcessorInput = $imageProcessorInput_l
        return $this
    }
    [void] process_0() {
        [MirrorImageJPanel_MirrorImageJPanel_Anon_process_1]::new().jinit_MirrorImageJPanel_MirrorImageJPanel_Anon_process_1_1($this).start_0()
    }
    [void] initComponents_0() {
        $this.jLayeredPane1 = [JLayeredPane]::new().jinit_JLayeredPane_0()
        $this.buttonGroup = [ButtonGroup]::new().jinit_ButtonGroup_0()
        $this.jPanel1 = [MirrorImageJPanel_MirrorImageJPanel_Anon_initComponents_1]::new().jinit_MirrorImageJPanel_MirrorImageJPanel_Anon_initComponents_1_1($this)
        $this.jPanel2 = [JPanel]::new().jinit_JPanel_0()
        $this.horizontalJCheckBox = [JCheckBox]::new().jinit_JCheckBox_0()
        $this.verticleJCheckBox = [JCheckBox]::new().jinit_JCheckBox_0()
        $this.generateJButton = [JButton]::new().jinit_JButton_0()
        $this.renameJRadioButton = [JRadioButton]::new().jinit_JRadioButton_0()
        $this.writeOverOriginalJRadioButton = [JRadioButton]::new().jinit_JRadioButton_0()
        $this.jPanel3 = [JPanel]::new().jinit_JPanel_0()
        $this.jLabel2 = [JLabel]::new().jinit_JLabel_0()
        $jPanel1Layout = [GroupLayout]::new().jinit_GroupLayout_1($this.jPanel1)
        $this.jPanel1.setLayout_1($jPanel1Layout)
        $jPanel1Layout.setHorizontalGroup_1($jPanel1Layout.createParallelGroup_1([org]::jdesktop.layout.GroupLayout.LEADING).add_3(0, 522, [JShort]::MAX_VALUE))
        $jPanel1Layout.setVerticalGroup_1($jPanel1Layout.createParallelGroup_1([org]::jdesktop.layout.GroupLayout.LEADING).add_3(0, 230, [JShort]::MAX_VALUE))
        $this.horizontalJCheckBox.setSelected_1($true)
        $this.horizontalJCheckBox.setText_1('Horizontal')
        $this.horizontalJCheckBox.setEnabled_1($false)
        $this.verticleJCheckBox.setText_1('Verticle')
        $this.verticleJCheckBox.setEnabled_1($false)
        $this.generateJButton.setText_1('Generate')
        $this.generateJButton.addActionListener_1([MirrorImageJPanel_MirrorImageJPanel_Anon_initComponents_2]::new().jinit_MirrorImageJPanel_MirrorImageJPanel_Anon_initComponents_2_1($this))
        $this.renameJRadioButton.setText_1('Save As filename_mirror')
        $this.renameJRadioButton.addActionListener_1([MirrorImageJPanel_MirrorImageJPanel_Anon_initComponents_3]::new().jinit_MirrorImageJPanel_MirrorImageJPanel_Anon_initComponents_3_1($this))
        $this.writeOverOriginalJRadioButton.setText_1('Write Over Original')
        $jPanel2Layout = [GroupLayout]::new().jinit_GroupLayout_1($this.jPanel2)
        $this.jPanel2.setLayout_1($jPanel2Layout)
        $jPanel2Layout.setHorizontalGroup_1($jPanel2Layout.createParallelGroup_1([org]::jdesktop.layout.GroupLayout.LEADING).add_1($jPanel2Layout.createSequentialGroup_0().addContainerGap_2([org]::jdesktop.layout.GroupLayout.DEFAULT_SIZE, [JShort]::MAX_VALUE).add_1($this.verticleJCheckBox).addPreferredGap_1([org]::jdesktop.layout.LayoutStyle.UNRELATED).add_1($this.horizontalJCheckBox).addPreferredGap_1([org]::jdesktop.layout.LayoutStyle.RELATED).add_1($this.writeOverOriginalJRadioButton).addPreferredGap_1([org]::jdesktop.layout.LayoutStyle.UNRELATED).add_1($this.renameJRadioButton).addPreferredGap_1([org]::jdesktop.layout.LayoutStyle.RELATED).add_1($this.generateJButton).add_3(37, 37, 37)))
        $jPanel2Layout.setVerticalGroup_1($jPanel2Layout.createParallelGroup_1([org]::jdesktop.layout.GroupLayout.LEADING).add_1($jPanel2Layout.createSequentialGroup_0().add_1($jPanel2Layout.createParallelGroup_1([org]::jdesktop.layout.GroupLayout.BASELINE).add_1($this.horizontalJCheckBox).add_1($this.verticleJCheckBox).add_1($this.writeOverOriginalJRadioButton).add_1($this.renameJRadioButton).add_1($this.generateJButton)).addContainerGap_0()))
        $this.jLabel2.setText_1('Results:')
        $jPanel3Layout = [GroupLayout]::new().jinit_GroupLayout_1($this.jPanel3)
        $this.jPanel3.setLayout_1($jPanel3Layout)
        $jPanel3Layout.setHorizontalGroup_1($jPanel3Layout.createParallelGroup_1([org]::jdesktop.layout.GroupLayout.LEADING).add_1($jPanel3Layout.createSequentialGroup_0().add_1($this.jLabel2).addContainerGap_2(433, [JShort]::MAX_VALUE)))
        $jPanel3Layout.setVerticalGroup_1($jPanel3Layout.createParallelGroup_1([org]::jdesktop.layout.GroupLayout.LEADING).add_1($this.jLabel2))
        $layout = [GroupLayout]::new().jinit_GroupLayout_1($this)
        $this.setLayout_1($layout)
        $layout.setHorizontalGroup_1($layout.createParallelGroup_1([org]::jdesktop.layout.GroupLayout.LEADING).add_2([org]::jdesktop.layout.GroupLayout.TRAILING, $layout.createSequentialGroup_0().addContainerGap_0().add_4($this.jPanel3, [org]::jdesktop.layout.GroupLayout.DEFAULT_SIZE, [org]::jdesktop.layout.GroupLayout.DEFAULT_SIZE, [JShort]::MAX_VALUE).addContainerGap_0()).add_4($this.jPanel1, [org]::jdesktop.layout.GroupLayout.DEFAULT_SIZE, [org]::jdesktop.layout.GroupLayout.DEFAULT_SIZE, [JShort]::MAX_VALUE).add_1($layout.createSequentialGroup_0().add_4($this.jPanel2, [org]::jdesktop.layout.GroupLayout.DEFAULT_SIZE, [org]::jdesktop.layout.GroupLayout.DEFAULT_SIZE, [JShort]::MAX_VALUE).addContainerGap_2([org]::jdesktop.layout.GroupLayout.DEFAULT_SIZE, [JShort]::MAX_VALUE)))
        $layout.setVerticalGroup_1($layout.createParallelGroup_1([org]::jdesktop.layout.GroupLayout.LEADING).add_1($layout.createSequentialGroup_0().add_4($this.jPanel2, [org]::jdesktop.layout.GroupLayout.PREFERRED_SIZE, 25, [org]::jdesktop.layout.GroupLayout.PREFERRED_SIZE).addPreferredGap_1([org]::jdesktop.layout.LayoutStyle.RELATED).add_4($this.jPanel3, [org]::jdesktop.layout.GroupLayout.PREFERRED_SIZE, [org]::jdesktop.layout.GroupLayout.DEFAULT_SIZE, [org]::jdesktop.layout.GroupLayout.PREFERRED_SIZE).addPreferredGap_1([org]::jdesktop.layout.LayoutStyle.RELATED).add_4($this.jPanel1, [org]::jdesktop.layout.GroupLayout.DEFAULT_SIZE, [org]::jdesktop.layout.GroupLayout.DEFAULT_SIZE, [JShort]::MAX_VALUE)))
    }
    [void] generateJButtonActionPerformed_1($evt) {
        $this.process_0()
    }
    [void] renameJRadioButtonActionPerformed_1($evt) {
    }
    [object] getImageProcessorInput_0() {
        return $this.imageProcessorInput
        return $null
    }
    [void] setImageProcessorInput_1($imageProcessorInput_l) {
        $this.imageProcessorInput = $imageProcessorInput_l
    }
}

class MirrorImageJPanel_MirrorImageJPanel_Anon_process_1 : Thread {
    [object] $jouter = $null

    [void] initFields_MirrorImageJPanel_MirrorImageJPanel_Anon_process_1() {
    }
        [object] jinit_MirrorImageJPanel_MirrorImageJPanel_Anon_process_1_1($jouter_l) {
            $this.jinit_Thread_0()
            $this.initFields_MirrorImageJPanel_MirrorImageJPanel_Anon_process_1()
            $this.jouter = $jouter_l
            return $this
        }
        [void] run_0() {
            $logUtil = [LogUtil]::getInstance_0()
            try {
                $imageProcessorInput = $this.jouter.getImageProcessorInput_0()
                $bufferedImageArray = $imageProcessorInput.getBufferedImageArray_0()
                $index = 0
                for (; ($index -lt $bufferedImageArray.Length); $index++) {
                    $this.jouter.result = [MirrorImageUtil]::getInstance_0().getImage_3($bufferedImageArray[$index], $this.jouter.verticleJCheckBox.isSelected_0(), $this.jouter.horizontalJCheckBox.isSelected_0())
                    $file = $imageProcessorInput.getFiles_0()[$index]
                    if ($this.jouter.writeOverOriginalJRadioButton.isSelected_0()) {
                    } elseif ($this.jouter.renameJRadioButton.isSelected_0()) {
                        $filePath = $file.getAbsolutePath_0()
                        $extensionIndex = $filePath.indexOf_1($this.jouter.imageStrings.PNG_EXTENSION)
                        $filePath = (($filePath.substring_2(0, $extensionIndex) + '_mirror') + $this.jouter.imageStrings.PNG_EXTENSION)
                        $logUtil.putF_3(('Renamed File: ' + $filePath), $this, $this.jouter.commonStrings.RUN)
                        $file = [File]::new().jinit_File_1($filePath)
                    }
                    $isWritten = [ImageIO]::write_3($this.jouter.result, $this.jouter.imageStrings.PNG, $file)
                    $logUtil.putF_3(((('File: ' + [JR]::str($file)) + ' Wrote: ') + [JR]::str($isWritten)), $this, $this.jouter.commonStrings.RUN)
                    $this.jouter.getParent_0().repaint_0()
                }
            } catch {
                $jcaughtN75860 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN75860, [Exception])) {
                    $e = $jcaughtN75860
                $logUtil.put_4($this.jouter.commonStrings.EXCEPTION, $this, $this.jouter.commonStrings.RUN, $e)
                } else {
                    throw $jcaughtN75860
                }
            }
        }
}

class MirrorImageJPanel_MirrorImageJPanel_Anon_initComponents_1 : JPanel {
    [object] $jouter = $null

    [void] initFields_MirrorImageJPanel_MirrorImageJPanel_Anon_initComponents_1() {
    }
        [object] jinit_MirrorImageJPanel_MirrorImageJPanel_Anon_initComponents_1_1($jouter_l) {
            $this.jinit_JPanel_0()
            $this.initFields_MirrorImageJPanel_MirrorImageJPanel_Anon_initComponents_1()
            $this.jouter = $jouter_l
            return $this
        }
        [void] paint_1($graphics) {
            if ((-not [JR]::isNull($this.jouter.result))) {
                $graphics.drawImage_6($this.jouter.result, 0, 0, $this.jouter.result.getWidth_1($null), $this.jouter.result.getHeight_1($null), $null)
            }
        }
}

class MirrorImageJPanel_MirrorImageJPanel_Anon_initComponents_2 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_MirrorImageJPanel_MirrorImageJPanel_Anon_initComponents_2() {
    }
        [object] jinit_MirrorImageJPanel_MirrorImageJPanel_Anon_initComponents_2_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_MirrorImageJPanel_MirrorImageJPanel_Anon_initComponents_2()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.generateJButtonActionPerformed_1($evt)
        }
}

class MirrorImageJPanel_MirrorImageJPanel_Anon_initComponents_3 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_MirrorImageJPanel_MirrorImageJPanel_Anon_initComponents_3() {
    }
        [object] jinit_MirrorImageJPanel_MirrorImageJPanel_Anon_initComponents_3_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_MirrorImageJPanel_MirrorImageJPanel_Anon_initComponents_3()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.renameJRadioButtonActionPerformed_1($evt)
        }
}


