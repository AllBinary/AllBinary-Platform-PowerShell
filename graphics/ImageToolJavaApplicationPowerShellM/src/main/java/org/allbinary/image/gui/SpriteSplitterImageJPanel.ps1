# Generated Code Do Not Modify
# package org.allbinary.image.gui

class SpriteSplitterImageJPanel : JPanel {
    static [string] $jinterfaces = ' ImageProcessedVisitor '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $commonSeps = $null
    [object] $imageStrings = $null
    [object] $imageProcessorInput = $null
    [object] $result = $null
    [object] $generateJButton = $null
    [object] $heightReductionTextField = $null
    [object] $increaseHeightTextField = $null
    [object] $increaseWidthTextField = $null
    [object] $jLabel1 = $null
    [object] $jLabel2 = $null
    [object] $jLabel3 = $null
    [object] $jLabel4 = $null
    [object] $jLabel5 = $null
    [object] $jLabel6 = $null
    [object] $jLabel7 = $null
    [object] $jLabel8 = $null
    [object] $jPanel1 = $null
    [object] $jPanel2 = $null
    [object] $spriteTypeJComboBox = $null
    [object] $totalAnimationsJComboBox = $null
    [object] $totalFramesJComboBox = $null
    [object] $widthReductionTextField = $null
    [object] $writeOverOriginalJCheckBox = $null

    [void] initFields_SpriteSplitterImageJPanel() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.commonSeps = [CommonSeps]::getInstance_0()
        $this.imageStrings = [ImageStrings]::getInstance_0()
    }
    [object] jinit_SpriteSplitterImageJPanel_1($imageProcessorInput_l) {
        $this.jinit_JPanel_0()
        $this.initFields_SpriteSplitterImageJPanel()
        $this.initComponents_0()
        $this.imageProcessorInput = $imageProcessorInput_l
        return $this
    }
    [void] process_0() {
        [SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_process_1]::new().jinit_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_process_1_1($this).start_0()
    }
    [void] initComponents_0() {
        $this.writeOverOriginalJCheckBox = [JCheckBox]::new().jinit_JCheckBox_0()
        $this.widthReductionTextField = [JTextField]::new().jinit_JTextField_0()
        $this.jLabel5 = [JLabel]::new().jinit_JLabel_0()
        $this.jPanel1 = [SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_1]::new().jinit_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_1_1($this)
        $this.jLabel4 = [JLabel]::new().jinit_JLabel_0()
        $this.jLabel6 = [JLabel]::new().jinit_JLabel_0()
        $this.heightReductionTextField = [JTextField]::new().jinit_JTextField_0()
        $this.generateJButton = [JButton]::new().jinit_JButton_0()
        $this.jPanel2 = [JPanel]::new().jinit_JPanel_0()
        $this.jLabel1 = [JLabel]::new().jinit_JLabel_0()
        $this.totalFramesJComboBox = [JComboBox]::new().jinit_JComboBox_0()
        $size = 70
        $animationStringArray2 = [object[]]::new([JR]::i32($size - 1))
        $index = 1
        for (; ($index -lt $size); $index++) {
            $animationStringArray2[[JR]::i32($index - 1)] = [JInteger]::toString_1($index)
        }
        $this.totalFramesJComboBox.setModel_1([DefaultComboBoxModel]::new().jinit_DefaultComboBoxModel_1($animationStringArray2))
        $this.jLabel2 = [JLabel]::new().jinit_JLabel_0()
        $this.totalAnimationsJComboBox = [JComboBox]::new().jinit_JComboBox_0()
        $animationStringArray = [object[]]::new([JR]::i32($size - 1))
        $index = 1
        for (; ($index -lt $size); $index++) {
            $animationStringArray[[JR]::i32($index - 1)] = [JInteger]::toString_1($index)
        }
        $this.totalAnimationsJComboBox.setModel_1([DefaultComboBoxModel]::new().jinit_DefaultComboBoxModel_1($animationStringArray))
        $this.jLabel3 = [JLabel]::new().jinit_JLabel_0()
        $this.spriteTypeJComboBox = [JComboBox]::new().jinit_JComboBox_0()
        $this.spriteTypeJComboBox.setModel_1([DefaultComboBoxModel]::new().jinit_DefaultComboBoxModel_1([object[]]@([SpriteSplitterUtil]::getInstance_0().DIRECTIONAL_ANIMATIONS, [SpriteSplitterUtil]::getInstance_0().HORIZONTAL_ANIMATIONS, [SpriteSplitterUtil]::getInstance_0().HORIZONTAL_SPRITE)))
        $this.jLabel7 = [JLabel]::new().jinit_JLabel_0()
        $this.increaseWidthTextField = [JTextField]::new().jinit_JTextField_0()
        $this.jLabel8 = [JLabel]::new().jinit_JLabel_0()
        $this.increaseHeightTextField = [JTextField]::new().jinit_JTextField_0()
        $this.writeOverOriginalJCheckBox.setText_1('Write Over Original')
        $this.writeOverOriginalJCheckBox.addActionListener_1([SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_2]::new().jinit_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_2_1($this))
        $this.widthReductionTextField.setText_1([CommonPhoneStrings]::getInstance_0().ZERO)
        $this.widthReductionTextField.addActionListener_1([SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_3]::new().jinit_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_3_1($this))
        $this.jLabel5.setText_1('Less Width:')
        $this.jLabel4.setText_1('Results:')
        $jPanel1Layout = [GroupLayout]::new().jinit_GroupLayout_1($this.jPanel1)
        $this.jPanel1.setLayout_1($jPanel1Layout)
        $jPanel1Layout.setHorizontalGroup_1($jPanel1Layout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGroup_1($jPanel1Layout.createSequentialGroup_0().addComponent_1($this.jLabel4).addGap_3(0, 0, [JShort]::MAX_VALUE)))
        $jPanel1Layout.setVerticalGroup_1($jPanel1Layout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGroup_1($jPanel1Layout.createSequentialGroup_0().addComponent_1($this.jLabel4).addGap_3(0, 184, [JShort]::MAX_VALUE)))
        $this.jLabel6.setText_1('Less Height:')
        $this.heightReductionTextField.setText_1([CommonPhoneStrings]::getInstance_0().ZERO)
        $this.generateJButton.setText_1('Generate')
        $this.generateJButton.addActionListener_1([SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_4]::new().jinit_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_4_1($this))
        $this.jLabel1.setText_1('Row Total:')
        $this.totalFramesJComboBox.setSelectedIndex_1(1)
        $this.totalFramesJComboBox.addActionListener_1([SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_5]::new().jinit_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_5_1($this))
        $this.jLabel2.setText_1('Column Total :')
        $this.totalAnimationsJComboBox.setSelectedIndex_1(3)
        $this.totalAnimationsJComboBox.addActionListener_1([SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_6]::new().jinit_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_6_1($this))
        $this.jLabel3.setText_1('Type:')
        $this.spriteTypeJComboBox.addActionListener_1([SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_7]::new().jinit_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_7_1($this))
        $jPanel2Layout = [GroupLayout]::new().jinit_GroupLayout_1($this.jPanel2)
        $this.jPanel2.setLayout_1($jPanel2Layout)
        $jPanel2Layout.setHorizontalGroup_1($jPanel2Layout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGroup_2([GroupLayout]::Alignment.TRAILING, $jPanel2Layout.createSequentialGroup_0().addContainerGap_0().addComponent_1($this.jLabel1).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addComponent_4($this.totalFramesJComboBox, [GroupLayout]::PREFERRED_SIZE, 48, [GroupLayout]::PREFERRED_SIZE).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addComponent_1($this.jLabel2).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addComponent_4($this.totalAnimationsJComboBox, [GroupLayout]::PREFERRED_SIZE, 39, [GroupLayout]::PREFERRED_SIZE).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addComponent_1($this.jLabel3).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addComponent_4($this.spriteTypeJComboBox, [GroupLayout]::PREFERRED_SIZE, 172, [GroupLayout]::PREFERRED_SIZE).addContainerGap_2([GroupLayout]::DEFAULT_SIZE, [JShort]::MAX_VALUE)))
        $jPanel2Layout.setVerticalGroup_1($jPanel2Layout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGroup_1($jPanel2Layout.createSequentialGroup_0().addContainerGap_2([GroupLayout]::DEFAULT_SIZE, [JShort]::MAX_VALUE).addGroup_1($jPanel2Layout.createParallelGroup_1([GroupLayout]::Alignment.BASELINE).addComponent_1($this.jLabel1).addComponent_4($this.totalFramesJComboBox, [GroupLayout]::PREFERRED_SIZE, [GroupLayout]::DEFAULT_SIZE, [GroupLayout]::PREFERRED_SIZE).addComponent_1($this.jLabel2).addComponent_4($this.totalAnimationsJComboBox, [GroupLayout]::PREFERRED_SIZE, [GroupLayout]::DEFAULT_SIZE, [GroupLayout]::PREFERRED_SIZE).addComponent_1($this.jLabel3).addComponent_4($this.spriteTypeJComboBox, [GroupLayout]::PREFERRED_SIZE, [GroupLayout]::DEFAULT_SIZE, [GroupLayout]::PREFERRED_SIZE))))
        $this.jLabel7.setText_1('More Width:')
        $this.increaseWidthTextField.setText_1([CommonPhoneStrings]::getInstance_0().ZERO)
        $this.increaseWidthTextField.addActionListener_1([SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_8]::new().jinit_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_8_1($this))
        $this.jLabel8.setText_1('More Height:')
        $this.increaseHeightTextField.setText_1([CommonPhoneStrings]::getInstance_0().ZERO)
        $layout = [GroupLayout]::new().jinit_GroupLayout_1($this)
        $this.setLayout_1($layout)
        $layout.setHorizontalGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGroup_1($layout.createSequentialGroup_0().addComponent_4($this.jPanel2, [GroupLayout]::PREFERRED_SIZE, 415, [JShort]::MAX_VALUE).addGap_3(78, 78, 78)).addGroup_1($layout.createSequentialGroup_0().addContainerGap_0().addGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addComponent_4($this.jPanel1, [GroupLayout]::DEFAULT_SIZE, [GroupLayout]::DEFAULT_SIZE, [JShort]::MAX_VALUE).addGroup_1($layout.createSequentialGroup_0().addGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGroup_1($layout.createSequentialGroup_0().addComponent_1($this.writeOverOriginalJCheckBox).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addComponent_1($this.generateJButton)).addGroup_1($layout.createSequentialGroup_0().addComponent_1($this.jLabel5).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addComponent_4($this.widthReductionTextField, [GroupLayout]::PREFERRED_SIZE, 41, [GroupLayout]::PREFERRED_SIZE).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addComponent_1($this.jLabel6).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addComponent_4($this.heightReductionTextField, [GroupLayout]::PREFERRED_SIZE, 46, [GroupLayout]::PREFERRED_SIZE).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addComponent_1($this.jLabel7).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addComponent_4($this.increaseWidthTextField, [GroupLayout]::PREFERRED_SIZE, 41, [GroupLayout]::PREFERRED_SIZE).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addComponent_1($this.jLabel8).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addComponent_4($this.increaseHeightTextField, [GroupLayout]::PREFERRED_SIZE, 46, [GroupLayout]::PREFERRED_SIZE))).addGap_3(0, 0, [JShort]::MAX_VALUE))).addContainerGap_0()))
        $layout.setVerticalGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGroup_1($layout.createSequentialGroup_0().addComponent_4($this.jPanel2, [GroupLayout]::PREFERRED_SIZE, [GroupLayout]::DEFAULT_SIZE, [GroupLayout]::PREFERRED_SIZE).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.BASELINE).addComponent_1($this.jLabel7).addComponent_4($this.increaseWidthTextField, [GroupLayout]::PREFERRED_SIZE, 22, [GroupLayout]::PREFERRED_SIZE).addComponent_1($this.jLabel8).addComponent_4($this.increaseHeightTextField, [GroupLayout]::PREFERRED_SIZE, [GroupLayout]::DEFAULT_SIZE, [GroupLayout]::PREFERRED_SIZE)).addGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.BASELINE).addComponent_1($this.jLabel5).addComponent_4($this.widthReductionTextField, [GroupLayout]::PREFERRED_SIZE, 22, [GroupLayout]::PREFERRED_SIZE).addComponent_1($this.jLabel6).addComponent_4($this.heightReductionTextField, [GroupLayout]::PREFERRED_SIZE, [GroupLayout]::DEFAULT_SIZE, [GroupLayout]::PREFERRED_SIZE))).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.BASELINE).addComponent_1($this.writeOverOriginalJCheckBox).addComponent_1($this.generateJButton)).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addComponent_4($this.jPanel1, [GroupLayout]::DEFAULT_SIZE, [GroupLayout]::DEFAULT_SIZE, [JShort]::MAX_VALUE)))
    }
    [void] writeOverOriginalJCheckBoxActionPerformed_1($evt) {
    }
    [void] generateJButtonActionPerformed_1($evt) {
        $this.process_0()
    }
    [void] spriteTypeJComboBoxActionPerformed_1($evt) {
        $spriteSplitterUtil = [SpriteSplitterUtil]::getInstance_0()
        $this.jLabel1.setText_1($spriteSplitterUtil.ANIMATIONS_LABELS[$this.spriteTypeJComboBox.getSelectedIndex_0()])
        $this.jLabel2.setText_1($spriteSplitterUtil.ANIMATIONS_LABELS[[JR]::i32($this.spriteTypeJComboBox.getSelectedIndex_0() + 1)])
    }
    [void] totalAnimationsJComboBoxActionPerformed_1($evt) {
    }
    [void] totalFramesJComboBoxActionPerformed_1($evt) {
    }
    [void] widthReductionTextFieldActionPerformed_1($evt) {
    }
    [void] increaseWidthTextFieldActionPerformed_1($evt) {
    }
    [object] getImageProcessorInput_0() {
        return $this.imageProcessorInput
        return $null
    }
    [void] setImageProcessorInput_1($imageProcessorInput_l) {
        $this.imageProcessorInput = $imageProcessorInput_l
    }
    [void] visit_3($generatedBufferedImage, $name, $index) {
        $this.logUtil.putF_3($this.commonStrings.VISIT, $this, $this.commonStrings.VISIT)
        $this.result = $generatedBufferedImage
        $this.getParent_0().repaint_0()
        $file = $this.imageProcessorInput.getFiles_0()[$index]
        if ((-not $this.writeOverOriginalJCheckBox.isSelected_0())) {
            $filePath = $file.getAbsolutePath_0()
            $extensionIndex = $filePath.indexOf_1($this.imageStrings.PNG_EXTENSION)
            $filePath = [StringMaker]::new().jinit_StringMaker_0().append_1($filePath.substring_2(0, $extensionIndex)).append_1($this.commonSeps.UNDERSCORE).append_1($name).append_1($this.imageStrings.PNG_EXTENSION).toString_0()
            $file = [File]::new().jinit_File_1($filePath)
        }
        $isWritten = [ImageIO]::write_3($this.result, $this.imageStrings.PNG, $file)
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1('File: ').append_1([StringUtil]::getInstance_0().toString_1($file)).append_1(' Wrote: ').appendboolean_1($isWritten).toString_0(), $this, $this.commonStrings.RUN)
    }
}

class SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_process_1 : Thread {
    [object] $jouter = $null

    [void] initFields_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_process_1() {
    }
        [object] jinit_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_process_1_1($jouter_l) {
            $this.jinit_Thread_0()
            $this.initFields_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_process_1()
            $this.jouter = $jouter_l
            return $this
        }
        [void] run_0() {
            $logUtil = [LogUtil]::getInstance_0()
            try {
                $spriteSplitterUtil = [SpriteSplitterUtil]::getInstance_0()
                $spriteType = $this.jouter.spriteTypeJComboBox.getSelectedItem_0()
                $totalFrames = [JInteger]::valueOf_1($this.jouter.totalFramesJComboBox.getSelectedItem_0())
                $totalAnimations = [JInteger]::valueOf_1($this.jouter.totalAnimationsJComboBox.getSelectedItem_0())
                $widthReduction = [JInteger]::valueOf_1($this.jouter.widthReductionTextField.getText_0())
                $heightReduction = [JInteger]::valueOf_1($this.jouter.heightReductionTextField.getText_0())
                $increaseWidth = [JInteger]::valueOf_1($this.jouter.increaseWidthTextField.getText_0())
                $increaseHeight = [JInteger]::valueOf_1($this.jouter.increaseHeightTextField.getText_0())
                $spriteSplitterUtil.process_9($this.jouter.getImageProcessorInput_0(), $totalFrames, $totalAnimations, $widthReduction, $heightReduction, $increaseWidth, $increaseHeight, $spriteType, $this.jouter)
            } catch {
                $jcaughtN79888 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN79888, [Exception])) {
                    $e = $jcaughtN79888
                $logUtil.put_4($this.jouter.commonStrings.EXCEPTION, $this, $this.jouter.commonStrings.RUN, $e)
                } else {
                    throw $jcaughtN79888
                }
            }
        }
}

class SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_1 : JPanel {
    [object] $jouter = $null

    [void] initFields_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_1() {
    }
        [object] jinit_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_1_1($jouter_l) {
            $this.jinit_JPanel_0()
            $this.initFields_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_1()
            $this.jouter = $jouter_l
            return $this
        }
        [void] paint_1($graphics) {
            if ((-not [JR]::isNull($this.jouter.result))) {
                $graphics.drawImage_6($this.jouter.result, 0, 0, $this.jouter.result.getWidth_1($null), $this.jouter.result.getHeight_1($null), $null)
            }
        }
}

class SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_2 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_2() {
    }
        [object] jinit_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_2_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_2()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.writeOverOriginalJCheckBoxActionPerformed_1($evt)
        }
}

class SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_3 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_3() {
    }
        [object] jinit_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_3_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_3()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.widthReductionTextFieldActionPerformed_1($evt)
        }
}

class SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_4 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_4() {
    }
        [object] jinit_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_4_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_4()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.generateJButtonActionPerformed_1($evt)
        }
}

class SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_5 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_5() {
    }
        [object] jinit_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_5_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_5()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.totalFramesJComboBoxActionPerformed_1($evt)
        }
}

class SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_6 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_6() {
    }
        [object] jinit_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_6_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_6()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.totalAnimationsJComboBoxActionPerformed_1($evt)
        }
}

class SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_7 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_7() {
    }
        [object] jinit_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_7_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_7()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.spriteTypeJComboBoxActionPerformed_1($evt)
        }
}

class SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_8 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_8() {
    }
        [object] jinit_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_8_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_8()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.increaseWidthTextFieldActionPerformed_1($evt)
        }
}


