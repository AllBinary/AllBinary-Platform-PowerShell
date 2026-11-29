# Generated Code Do Not Modify
# package org.allbinary.image.gui

class RotationSpriteImageJPanel : JPanel {
    static [string] $jinterfaces = ' ImageProcessorInputCompositeInterface '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $imageStrings = $null
    [object] $imageProcessorInput = $null
    [object] $result = $null
    [object] $generateJButton = $null
    [object] $jLabel1 = $null
    [object] $jLabel2 = $null
    [object] $jLabel3 = $null
    [object] $jPanel1 = $null
    [object] $jPanel2 = $null
    [object] $jPanel3 = $null
    [object] $totalAngleJComboBox = $null
    [object] $totalFramesJComboBox = $null
    [object] $writeOverOriginalJCheckBox = $null

    [void] initFields_RotationSpriteImageJPanel() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.imageStrings = [ImageStrings]::getInstance_0()
    }
    [object] jinit_RotationSpriteImageJPanel_1($imageProcessorInput_l) {
        $this.jinit_JPanel_0()
        $this.initFields_RotationSpriteImageJPanel()
        $this.initComponents_0()
        $this.imageProcessorInput = $imageProcessorInput_l
        return $this
    }
    [void] process_0() {
        [RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_process_1]::new().jinit_RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_process_1_1($this).start_0()
    }
    [void] initComponents_0() {
        $this.jPanel1 = [RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_initComponents_1]::new().jinit_RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_initComponents_1_1($this)
        $this.jPanel2 = [JPanel]::new().jinit_JPanel_0()
        $this.totalFramesJComboBox = [JComboBox]::new().jinit_JComboBox_0()
        $this.jLabel1 = [JLabel]::new().jinit_JLabel_0()
        $this.generateJButton = [JButton]::new().jinit_JButton_0()
        $this.totalAngleJComboBox = [JComboBox]::new().jinit_JComboBox_0()
        $this.jLabel3 = [JLabel]::new().jinit_JLabel_0()
        $this.writeOverOriginalJCheckBox = [JCheckBox]::new().jinit_JCheckBox_0()
        $this.jPanel3 = [JPanel]::new().jinit_JPanel_0()
        $this.jLabel2 = [JLabel]::new().jinit_JLabel_0()
        $jPanel1Layout = [GroupLayout]::new().jinit_GroupLayout_1($this.jPanel1)
        $this.jPanel1.setLayout_1($jPanel1Layout)
        $jPanel1Layout.setHorizontalGroup_1($jPanel1Layout.createParallelGroup_1([org]::jdesktop.layout.GroupLayout.LEADING).add_3(0, 436, [JShort]::MAX_VALUE))
        $jPanel1Layout.setVerticalGroup_1($jPanel1Layout.createParallelGroup_1([org]::jdesktop.layout.GroupLayout.LEADING).add_3(0, 227, [JShort]::MAX_VALUE))
        $this.totalFramesJComboBox.setModel_1([DefaultComboBoxModel]::new().jinit_DefaultComboBoxModel_1([object[]]@([CommonPhoneStrings]::getInstance_0().FOUR, [CommonPhoneStrings]::getInstance_0().NINE, '18', '20', '36')))
        $this.jLabel1.setText_1('Total Frames:')
        $this.generateJButton.setText_1('Generate')
        $this.generateJButton.addActionListener_1([RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_initComponents_2]::new().jinit_RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_initComponents_2_1($this))
        $this.totalAngleJComboBox.setModel_1([DefaultComboBoxModel]::new().jinit_DefaultComboBoxModel_1([object[]]@('360', '90')))
        $this.totalAngleJComboBox.addActionListener_1([RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_initComponents_3]::new().jinit_RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_initComponents_3_1($this))
        $this.jLabel3.setText_1('Total Angle:')
        $this.writeOverOriginalJCheckBox.setText_1('Write Over Original')
        $jPanel2Layout = [GroupLayout]::new().jinit_GroupLayout_1($this.jPanel2)
        $this.jPanel2.setLayout_1($jPanel2Layout)
        $jPanel2Layout.setHorizontalGroup_1($jPanel2Layout.createParallelGroup_1([org]::jdesktop.layout.GroupLayout.LEADING).add_1($jPanel2Layout.createSequentialGroup_0().add_3(8, 8, 8).add_1($this.jLabel1).addPreferredGap_1([org]::jdesktop.layout.LayoutStyle.RELATED).add_4($this.totalFramesJComboBox, [org]::jdesktop.layout.GroupLayout.PREFERRED_SIZE, [org]::jdesktop.layout.GroupLayout.DEFAULT_SIZE, [org]::jdesktop.layout.GroupLayout.PREFERRED_SIZE).addPreferredGap_1([org]::jdesktop.layout.LayoutStyle.RELATED).add_1($this.jLabel3).addPreferredGap_1([org]::jdesktop.layout.LayoutStyle.RELATED).add_4($this.totalAngleJComboBox, [org]::jdesktop.layout.GroupLayout.PREFERRED_SIZE, [org]::jdesktop.layout.GroupLayout.DEFAULT_SIZE, [org]::jdesktop.layout.GroupLayout.PREFERRED_SIZE).addPreferredGap_1([org]::jdesktop.layout.LayoutStyle.RELATED).add_1($this.writeOverOriginalJCheckBox).addPreferredGap_1([org]::jdesktop.layout.LayoutStyle.RELATED).add_1($this.generateJButton).addContainerGap_2([org]::jdesktop.layout.GroupLayout.DEFAULT_SIZE, [JShort]::MAX_VALUE)))
        $jPanel2Layout.setVerticalGroup_1($jPanel2Layout.createParallelGroup_1([org]::jdesktop.layout.GroupLayout.LEADING).add_1($jPanel2Layout.createParallelGroup_1([org]::jdesktop.layout.GroupLayout.BASELINE).add_1($this.jLabel1).add_4($this.totalFramesJComboBox, [org]::jdesktop.layout.GroupLayout.PREFERRED_SIZE, [org]::jdesktop.layout.GroupLayout.DEFAULT_SIZE, [org]::jdesktop.layout.GroupLayout.PREFERRED_SIZE).add_1($this.generateJButton).add_4($this.totalAngleJComboBox, [org]::jdesktop.layout.GroupLayout.PREFERRED_SIZE, [org]::jdesktop.layout.GroupLayout.DEFAULT_SIZE, [org]::jdesktop.layout.GroupLayout.PREFERRED_SIZE).add_1($this.jLabel3).add_1($this.writeOverOriginalJCheckBox)))
        $this.jLabel2.setText_1('Results:')
        $jPanel3Layout = [GroupLayout]::new().jinit_GroupLayout_1($this.jPanel3)
        $this.jPanel3.setLayout_1($jPanel3Layout)
        $jPanel3Layout.setHorizontalGroup_1($jPanel3Layout.createParallelGroup_1([org]::jdesktop.layout.GroupLayout.LEADING).add_1($jPanel3Layout.createSequentialGroup_0().add_1($this.jLabel2).addContainerGap_2(377, [JShort]::MAX_VALUE)))
        $jPanel3Layout.setVerticalGroup_1($jPanel3Layout.createParallelGroup_1([org]::jdesktop.layout.GroupLayout.LEADING).add_1($this.jLabel2))
        $layout = [GroupLayout]::new().jinit_GroupLayout_1($this)
        $this.setLayout_1($layout)
        $layout.setHorizontalGroup_1($layout.createParallelGroup_1([org]::jdesktop.layout.GroupLayout.LEADING).add_5([org]::jdesktop.layout.GroupLayout.TRAILING, $this.jPanel2, [org]::jdesktop.layout.GroupLayout.DEFAULT_SIZE, [org]::jdesktop.layout.GroupLayout.DEFAULT_SIZE, [JShort]::MAX_VALUE).add_1($layout.createSequentialGroup_0().addContainerGap_0().add_4($this.jPanel3, [org]::jdesktop.layout.GroupLayout.DEFAULT_SIZE, [org]::jdesktop.layout.GroupLayout.DEFAULT_SIZE, [JShort]::MAX_VALUE).addContainerGap_0()).add_4($this.jPanel1, [org]::jdesktop.layout.GroupLayout.DEFAULT_SIZE, [org]::jdesktop.layout.GroupLayout.DEFAULT_SIZE, [JShort]::MAX_VALUE))
        $layout.setVerticalGroup_1($layout.createParallelGroup_1([org]::jdesktop.layout.GroupLayout.LEADING).add_1($layout.createSequentialGroup_0().add_4($this.jPanel2, [org]::jdesktop.layout.GroupLayout.PREFERRED_SIZE, [org]::jdesktop.layout.GroupLayout.DEFAULT_SIZE, [org]::jdesktop.layout.GroupLayout.PREFERRED_SIZE).addPreferredGap_1([org]::jdesktop.layout.LayoutStyle.UNRELATED).add_4($this.jPanel3, [org]::jdesktop.layout.GroupLayout.PREFERRED_SIZE, [org]::jdesktop.layout.GroupLayout.DEFAULT_SIZE, [org]::jdesktop.layout.GroupLayout.PREFERRED_SIZE).addPreferredGap_1([org]::jdesktop.layout.LayoutStyle.RELATED).add_4($this.jPanel1, [org]::jdesktop.layout.GroupLayout.DEFAULT_SIZE, [org]::jdesktop.layout.GroupLayout.DEFAULT_SIZE, [JShort]::MAX_VALUE)))
    }
    [void] generateJButtonActionPerformed_1($evt) {
        $this.process_0()
    }
    [void] totalAngleJComboBoxActionPerformed_1($evt) {
    }
    [object] getImageProcessorInput_0() {
        return $this.imageProcessorInput
        return $null
    }
    [void] setImageProcessorInput_1($imageProcessorInput_l) {
        $this.imageProcessorInput = $imageProcessorInput_l
    }
}

class RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_process_1 : Thread {
    [object] $jouter = $null

    [void] initFields_RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_process_1() {
    }
        [object] jinit_RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_process_1_1($jouter_l) {
            $this.jinit_Thread_0()
            $this.initFields_RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_process_1()
            $this.jouter = $jouter_l
            return $this
        }
        [void] run_0() {
            $logUtil = [LogUtil]::getInstance_0()
            try {
                $generatedBufferedImageArray = $null
                $imageProcessorInput = $this.jouter.getImageProcessorInput_0()
                $bufferedImageArray = $imageProcessorInput.getBufferedImageArray_0()
                $index = 0
                for (; ($index -lt $bufferedImageArray.Length); $index++) {
                    $totalFrames = [JInteger]::valueOf_1($this.jouter.totalFramesJComboBox.getSelectedItem_0())
                    $totalAngle = [JInteger]::valueOf_1($this.jouter.totalAngleJComboBox.getSelectedItem_0())
                    $generatedBufferedImageArray = [ImageJ2SERotationUtil]::getInstance_0().getRotatedImages_3($bufferedImageArray[$index], $totalFrames, $totalAngle)
                    $this.jouter.result = [ImageJ2SERotationUtil]::getInstance_0().createSpriteImage_1($generatedBufferedImageArray)
                    $this.jouter.getParent_0().repaint_0()
                    $file = $imageProcessorInput.getFiles_0()[$index]
                    if ((-not $this.jouter.writeOverOriginalJCheckBox.isSelected_0())) {
                        $filePath = $file.getAbsolutePath_0()
                        $extensionIndex = $filePath.indexOf_1($this.jouter.imageStrings.PNG_EXTENSION)
                        $filePath = [StringMaker]::new().jinit_StringMaker_0().append_1($filePath.substring_2(0, $extensionIndex)).append_1([CommonSeps]::getInstance_0().UNDERSCORE).append_1('sprite').append_1($this.jouter.imageStrings.PNG_EXTENSION).toString_0()
                        $logUtil.putF_3(('New File Path: ' + $filePath), $this, $this.jouter.commonStrings.RUN)
                        $file = [File]::new().jinit_File_1($filePath)
                    }
                    $isWritten = [ImageIO]::write_3($this.jouter.result, $this.jouter.imageStrings.PNG, $file)
                    $logUtil.putF_3(((('File: ' + [JR]::str($file)) + ' Wrote: ') + [JR]::str($isWritten)), $this, $this.jouter.commonStrings.RUN)
                }
            } catch {
                $jcaughtN76527 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN76527, [Exception])) {
                    $e = $jcaughtN76527
                $logUtil.put_4($this.jouter.commonStrings.EXCEPTION, $this, $this.jouter.commonStrings.RUN, $e)
                } else {
                    throw $jcaughtN76527
                }
            }
        }
}

class RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_initComponents_1 : JPanel {
    [object] $jouter = $null

    [void] initFields_RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_initComponents_1() {
    }
        [object] jinit_RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_initComponents_1_1($jouter_l) {
            $this.jinit_JPanel_0()
            $this.initFields_RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_initComponents_1()
            $this.jouter = $jouter_l
            return $this
        }
        [void] paint_1($graphics) {
            if ((-not [JR]::isNull($this.jouter.result))) {
                $graphics.drawImage_6($this.jouter.result, 0, 0, $this.jouter.result.getWidth_1($null), $this.jouter.result.getHeight_1($null), $null)
            }
        }
}

class RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_initComponents_2 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_initComponents_2() {
    }
        [object] jinit_RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_initComponents_2_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_initComponents_2()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.generateJButtonActionPerformed_1($evt)
        }
}

class RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_initComponents_3 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_initComponents_3() {
    }
        [object] jinit_RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_initComponents_3_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_initComponents_3()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.totalAngleJComboBoxActionPerformed_1($evt)
        }
}


