# Generated Code Do Not Modify
# package org.allbinary.image.gui

class ResizeImageJPanel : JPanel {
    static [string] $jinterfaces = ' ImageProcessorInputCompositeInterface '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $imageProcessorInput = $null
    [object] $aboveJButton = $null
    [object] $adjustFor16AboveJButton = $null
    [object] $adjustFor16BelowJButton = $null
    [object] $floatPercentJTextField = $null
    [object] $jComboBox1 = $null
    [object] $jLabel1 = $null
    [object] $jLabel2 = $null
    [object] $jLabel3 = $null
    [object] $jTextField1 = $null
    [object] $jTextField2 = $null
    [object] $updateJButton = $null

    [void] initFields_ResizeImageJPanel() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_ResizeImageJPanel_1($imageProcessorInput_l) {
        $this.jinit_JPanel_0()
        $this.initFields_ResizeImageJPanel()
        $this.initComponents_0()
        $this.imageProcessorInput = $imageProcessorInput_l
        $numberStringArray = [object[]]::new(101)
        $numberStringArray[0] = [JInteger]::toString_1([JR]::i32(-1))
        $index = 1
        for (; ($index -lt 100); $index++) {
            $numberStringArray[$index] = [JInteger]::toString_1($index)
        }
        $this.jComboBox1.setModel_1([DefaultComboBoxModel]::new().jinit_DefaultComboBoxModel_1($numberStringArray))
        $araster = $this.imageProcessorInput.getBufferedImageArray_0()[0].getAlphaRaster_0()
        if (([JR]::isNull($araster))) {
            [JSystem]::out.println_1('there is no Alpha channel!!!!!!!!!')
        } else {
            [JSystem]::out.println_1('Alpha channel found !')
        }
        return $this
    }
    [void] process_0() {
        [ResizeImageJPanel_ResizeImageJPanel_Anon_process_1]::new().jinit_ResizeImageJPanel_ResizeImageJPanel_Anon_process_1_1($this).start_0()
    }
    [void] update_0() {
        [ResizeImageJPanel_ResizeImageJPanel_Anon_update_1]::new().jinit_ResizeImageJPanel_ResizeImageJPanel_Anon_update_1_1($this).start_0()
    }
    [void] updateFor16Above_0() {
        [ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Above_1]::new().jinit_ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Above_1_1($this).start_0()
    }
    [void] updateFor16Below_0() {
        [ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Below_1]::new().jinit_ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Below_1_1($this).start_0()
    }
    [object] getImageProcessorInput_0() {
        return $this.imageProcessorInput
        return $null
    }
    [void] setImageProcessorInput_1($imageProcessorInput_l) {
        $this.imageProcessorInput = $imageProcessorInput_l
    }
    [void] initComponents_0() {
        $this.jLabel1 = [JLabel]::new().jinit_JLabel_0()
        $this.jComboBox1 = [JComboBox]::new().jinit_JComboBox_0()
        $this.aboveJButton = [JButton]::new().jinit_JButton_0()
        $this.jTextField1 = [JTextField]::new().jinit_JTextField_0()
        $this.jLabel2 = [JLabel]::new().jinit_JLabel_0()
        $this.jLabel3 = [JLabel]::new().jinit_JLabel_0()
        $this.jTextField2 = [JTextField]::new().jinit_JTextField_0()
        $this.updateJButton = [JButton]::new().jinit_JButton_0()
        $this.floatPercentJTextField = [JTextField]::new().jinit_JTextField_0()
        $this.adjustFor16AboveJButton = [JButton]::new().jinit_JButton_0()
        $this.adjustFor16BelowJButton = [JButton]::new().jinit_JButton_0()
        $this.jLabel1.setText_1('Percent:')
        $this.jComboBox1.setModel_1([DefaultComboBoxModel]::new().jinit_DefaultComboBoxModel_1([object[]]@('Item 1', 'Item 2', 'Item 3', 'Item 4')))
        $this.aboveJButton.setText_1('Process')
        $this.aboveJButton.addActionListener_1([ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_1]::new().jinit_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_1_1($this))
        $this.jLabel2.setText_1('Width:')
        $this.jLabel3.setText_1('Height:')
        $this.updateJButton.setText_1('Update')
        $this.updateJButton.addActionListener_1([ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_2]::new().jinit_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_2_1($this))
        $this.floatPercentJTextField.setText_1('-1.000000')
        $this.floatPercentJTextField.setMinimumSize_1([Dimension]::new().jinit_Dimension_2(120, 22))
        $this.adjustFor16AboveJButton.setText_1('Adjust for 16 Above')
        $this.adjustFor16AboveJButton.addActionListener_1([ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_3]::new().jinit_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_3_1($this))
        $this.adjustFor16BelowJButton.setText_1('Adjust for 16 Below')
        $this.adjustFor16BelowJButton.addActionListener_1([ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_4]::new().jinit_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_4_1($this))
        $layout = [GroupLayout]::new().jinit_GroupLayout_1($this)
        $this.setLayout_1($layout)
        $layout.setHorizontalGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGroup_1($layout.createSequentialGroup_0().addContainerGap_0().addGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addComponent_1($this.jLabel1).addComponent_1($this.jLabel2).addComponent_1($this.jLabel3)).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addGroup_1($layout.createParallelGroup_2([GroupLayout]::Alignment.LEADING, $false).addComponent_4($this.jComboBox1, 0, [GroupLayout]::DEFAULT_SIZE, [JShort]::MAX_VALUE).addComponent_1($this.jTextField1).addComponent_1($this.jTextField2)).addPreferredGap_1([LayoutStyle]::ComponentPlacement.UNRELATED).addGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addComponent_4($this.floatPercentJTextField, [GroupLayout]::PREFERRED_SIZE, [GroupLayout]::DEFAULT_SIZE, [GroupLayout]::PREFERRED_SIZE).addComponent_1($this.adjustFor16AboveJButton).addComponent_1($this.adjustFor16BelowJButton)).addContainerGap_2([GroupLayout]::DEFAULT_SIZE, [JShort]::MAX_VALUE)).addGroup_1($layout.createSequentialGroup_0().addComponent_1($this.updateJButton).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addComponent_1($this.aboveJButton).addGap_3(0, 250, [JShort]::MAX_VALUE)))
        $layout.setVerticalGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGroup_1($layout.createSequentialGroup_0().addContainerGap_0().addGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.BASELINE).addComponent_1($this.jLabel1).addComponent_4($this.jComboBox1, [GroupLayout]::PREFERRED_SIZE, [GroupLayout]::DEFAULT_SIZE, [GroupLayout]::PREFERRED_SIZE).addComponent_4($this.floatPercentJTextField, [GroupLayout]::PREFERRED_SIZE, [GroupLayout]::DEFAULT_SIZE, [GroupLayout]::PREFERRED_SIZE)).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.BASELINE).addComponent_4($this.jTextField1, [GroupLayout]::PREFERRED_SIZE, [GroupLayout]::DEFAULT_SIZE, [GroupLayout]::PREFERRED_SIZE).addComponent_1($this.jLabel2).addComponent_1($this.adjustFor16AboveJButton)).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.BASELINE).addComponent_1($this.jLabel3).addComponent_4($this.jTextField2, [GroupLayout]::PREFERRED_SIZE, [GroupLayout]::DEFAULT_SIZE, [GroupLayout]::PREFERRED_SIZE).addComponent_1($this.adjustFor16BelowJButton)).addGap_3(18, 18, 18).addGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.BASELINE).addComponent_1($this.aboveJButton).addComponent_1($this.updateJButton)).addContainerGap_2(175, [JShort]::MAX_VALUE)))
    }
    [void] aboveJButtonActionPerformed_1($evt) {
        $this.process_0()
    }
    [void] updateJButtonActionPerformed_1($evt) {
        $this.update_0()
    }
    [void] adjustFor16AboveJButtonActionPerformed_1($evt) {
        $this.updateFor16Above_0()
    }
    [void] adjustFor16BelowJButtonActionPerformed_1($evt) {
        $this.updateFor16Below_0()
    }
}

class ResizeImageJPanel_ResizeImageJPanel_Anon_process_1 : Thread {
    [object] $jouter = $null

    [void] initFields_ResizeImageJPanel_ResizeImageJPanel_Anon_process_1() {
    }
        [object] jinit_ResizeImageJPanel_ResizeImageJPanel_Anon_process_1_1($jouter_l) {
            $this.jinit_Thread_0()
            $this.initFields_ResizeImageJPanel_ResizeImageJPanel_Anon_process_1()
            $this.jouter = $jouter_l
            return $this
        }
        [void] run_0() {
            $logUtil = [LogUtil]::getInstance_0()
            try {
                $imageUtil = [ImageUtil]::getInstance_0()
                $percent = [JInteger]::valueOf_1($this.jouter.jComboBox1.getSelectedItem_0())
                $percentAsFloat = [JFloat]::parseFloat_1($this.jouter.floatPercentJTextField.getText_0())
                $imageProcessorInput = $this.jouter.getImageProcessorInput_0()
                $files = $imageProcessorInput.getFiles_0()
                $generatedBufferedImageArray = $null
                if (($percentAsFloat.intValue_0() -ne [JR]::i32(-1))) {
                    $generatedBufferedImageArray = $imageUtil.createBufferedImage2_3($imageProcessorInput.getBufferedImageArray_0(), $percentAsFloat, $true)
                } elseif (($percent.intValue_0() -ne [JR]::i32(-1))) {
                    $generatedBufferedImageArray = $imageUtil.createBufferedImageForResize_3($imageProcessorInput.getBufferedImageArray_0(), $percent, $true)
                } else {
                    $width = [JInteger]::valueOf_1($this.jouter.jTextField1.getText_0())
                    $height = [JInteger]::valueOf_1($this.jouter.jTextField2.getText_0())
                    $generatedBufferedImageArray = $imageUtil.createBufferedImage3_4($imageProcessorInput.getBufferedImageArray_0(), $width, $height, $true)
                }
                $araster = $generatedBufferedImageArray[0].getAlphaRaster_0()
                if (([JR]::isNull($araster))) {
                    [JSystem]::out.println_1('No Alpha Channel In Result')
                } else {
                    [JSystem]::out.println_1('Found Alpha Channel In Result')
                }
                $imagePersistanceUtil = [ImagePersistanceUtil]::getInstance_0()
                $index = 0
                for (; ($index -lt $generatedBufferedImageArray.Length); $index++) {
                    $imagePersistanceUtil.saveWithBatik_2([FileWrapperUtil]::wrapFile_1($files[$index]), $generatedBufferedImageArray[$index])
                }
                $this.jouter.getParent_0().repaint_0()
            } catch {
                $jcaughtN76919 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN76919, [Exception])) {
                    $e = $jcaughtN76919
                $logUtil.put_4($this.jouter.commonStrings.EXCEPTION, $this, $this.jouter.commonStrings.RUN, $e)
                } else {
                    throw $jcaughtN76919
                }
            }
        }
}

class ResizeImageJPanel_ResizeImageJPanel_Anon_update_1 : Thread {
    [object] $jouter = $null

    [void] initFields_ResizeImageJPanel_ResizeImageJPanel_Anon_update_1() {
    }
        [object] jinit_ResizeImageJPanel_ResizeImageJPanel_Anon_update_1_1($jouter_l) {
            $this.jinit_Thread_0()
            $this.initFields_ResizeImageJPanel_ResizeImageJPanel_Anon_update_1()
            $this.jouter = $jouter_l
            return $this
        }
        [void] run_0() {
            $logUtil = [LogUtil]::getInstance_0()
            try {
                $imageProcessorInput = $this.jouter.getImageProcessorInput_0()
                $size = $imageProcessorInput.getBufferedImageArray_0().Length
                $bufferedImageArray = $imageProcessorInput.getBufferedImageArray_0()
                $bufferedImage = $null
                $index = 0
                for (; ($index -lt $size); $index++) {
                    $bufferedImage = $bufferedImageArray[0]
                    $this.jouter.jTextField1.setText_1([JInteger]::toString_1($bufferedImage.getWidth_0()))
                    $this.jouter.jTextField2.setText_1([JInteger]::toString_1($bufferedImage.getHeight_0()))
                }
                $this.jouter.getParent_0().repaint_0()
            } catch {
                $jcaughtN78445 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN78445, [Exception])) {
                    $e = $jcaughtN78445
                $logUtil.put_4($this.jouter.commonStrings.EXCEPTION, $this, $this.jouter.commonStrings.RUN, $e)
                } else {
                    throw $jcaughtN78445
                }
            }
        }
}

class ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Above_1 : Thread {
    [object] $jouter = $null

    [void] initFields_ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Above_1() {
    }
        [object] jinit_ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Above_1_1($jouter_l) {
            $this.jinit_Thread_0()
            $this.initFields_ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Above_1()
            $this.jouter = $jouter_l
            return $this
        }
        [void] run_0() {
            $logUtil = [LogUtil]::getInstance_0()
            try {
                $imageProcessorInput = $this.jouter.getImageProcessorInput_0()
                $size = $imageProcessorInput.getBufferedImageArray_0().Length
                $bufferedImageArray = $imageProcessorInput.getBufferedImageArray_0()
                $bufferedImage = $null
                $index = 0
                for (; ($index -lt $size); $index++) {
                    $bufferedImage = $bufferedImageArray[0]
                    $this.jouter.jTextField1.setText_1([JInteger]::toString_1([JR]::imul([JR]::idiv($bufferedImage.getWidth_0(), 16), 16)))
                    $this.jouter.jTextField2.setText_1([JInteger]::toString_1([JR]::imul([JR]::idiv($bufferedImage.getHeight_0(), 16), 16)))
                }
                $this.jouter.getParent_0().repaint_0()
            } catch {
                $jcaughtN79201 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN79201, [Exception])) {
                    $e = $jcaughtN79201
                $logUtil.put_4($this.jouter.commonStrings.EXCEPTION, $this, $this.jouter.commonStrings.RUN, $e)
                } else {
                    throw $jcaughtN79201
                }
            }
        }
}

class ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Below_1 : Thread {
    [object] $jouter = $null

    [void] initFields_ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Below_1() {
    }
        [object] jinit_ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Below_1_1($jouter_l) {
            $this.jinit_Thread_0()
            $this.initFields_ResizeImageJPanel_ResizeImageJPanel_Anon_updateFor16Below_1()
            $this.jouter = $jouter_l
            return $this
        }
        [void] run_0() {
            $logUtil = [LogUtil]::getInstance_0()
            try {
                $imageProcessorInput = $this.jouter.getImageProcessorInput_0()
                $size = $imageProcessorInput.getBufferedImageArray_0().Length
                $bufferedImageArray = $imageProcessorInput.getBufferedImageArray_0()
                $bufferedImage = $null
                $index = 0
                for (; ($index -lt $size); $index++) {
                    $bufferedImage = $bufferedImageArray[0]
                    $this.jouter.jTextField1.setText_1([JInteger]::toString_1([JR]::imul(([JR]::i32(([JR]::idiv($bufferedImage.getWidth_0(), 16)) + 1)), 16)))
                    $this.jouter.jTextField2.setText_1([JInteger]::toString_1([JR]::imul(([JR]::i32(([JR]::idiv($bufferedImage.getHeight_0(), 16)) + 1)), 16)))
                }
                $this.jouter.getParent_0().repaint_0()
            } catch {
                $jcaughtN79993 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN79993, [Exception])) {
                    $e = $jcaughtN79993
                $logUtil.put_4($this.jouter.commonStrings.EXCEPTION, $this, $this.jouter.commonStrings.RUN, $e)
                } else {
                    throw $jcaughtN79993
                }
            }
        }
}

class ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_1 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_1() {
    }
        [object] jinit_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_1_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_1()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.aboveJButtonActionPerformed_1($evt)
        }
}

class ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_2 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_2() {
    }
        [object] jinit_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_2_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_2()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.updateJButtonActionPerformed_1($evt)
        }
}

class ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_3 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_3() {
    }
        [object] jinit_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_3_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_3()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.adjustFor16AboveJButtonActionPerformed_1($evt)
        }
}

class ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_4 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_4() {
    }
        [object] jinit_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_4_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_ResizeImageJPanel_ResizeImageJPanel_Anon_initComponents_4()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.adjustFor16BelowJButtonActionPerformed_1($evt)
        }
}


