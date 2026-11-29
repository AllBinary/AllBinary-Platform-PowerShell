# Generated Code Do Not Modify
# package org.allbinary.image.gui

class ImageUnifierJPanel : JPanel {
    static [string] $jinterfaces = ' ImageProcessorInputCompositeInterface '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $imageStrings = $null
    [object] $imagesRatioUtil = $null
    [object] $imageProcessorInput = $null
    [object] $icon = $null
    [object] $imageUnifierProperties = $null
    [object] $result = $null
    [object] $isImageFillIn = $false
    [object] $avgRatioJTextField = $null
    [object] $cellHeightJTextField = $null
    [object] $cellRatioJTextField = $null
    [object] $cellWidthJTextField = $null
    [object] $columnsJTextField = $null
    [object] $downJButton = $null
    [object] $fudgeItJButton = $null
    [object] $imageJList = $null
    [object] $jButton1 = $null
    [object] $jButton2 = $null
    [object] $jButtonOrder = $null
    [object] $jLabel1 = $null
    [object] $jLabel2 = $null
    [object] $jLabel3 = $null
    [object] $jLabel4 = $null
    [object] $jLabel5 = $null
    [object] $jLabel6 = $null
    [object] $jPanel1 = $null
    [object] $jScrollPane1 = $null
    [object] $jScrollPane2 = $null
    [object] $rowsJTextField = $null
    [object] $upJButton = $null

    [void] initFields_ImageUnifierJPanel() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.imageStrings = [ImageStrings]::getInstance_0()
        $this.imagesRatioUtil = [ImagesRatioUtil]::getInstance_0()
        $this.isImageFillIn = $true
    }
    [object] jinit_ImageUnifierJPanel_1($imageProcessorInput_l) {
        $this.jinit_JPanel_0()
        $this.initFields_ImageUnifierJPanel()
        $this.initComponents_0()
        $this.setImageProcessorInput_1($imageProcessorInput_l)
        return $this
    }
    [void] init_0() {
        try {
            $imageProcessorInput_l = $this.getImageProcessorInput_0()
            $bufferedImageArray = $imageProcessorInput_l.getBufferedImageArray_0()
            $this.icon = [object[]]::new($bufferedImageArray.Length)
            $defaultListModel = [DefaultListModel]::new().jinit_DefaultListModel_0()
            $index = 0
            for (; ($index -lt $bufferedImageArray.Length); $index++) {
                $width = $bufferedImageArray[$index].getWidth_0()
                $height = $bufferedImageArray[$index].getHeight_0()
                $newWidth = 52
                $oldRatio = ($width / $height)
                $newHeight = [JR]::d2i((([double]($newWidth) / $oldRatio)))
                $iconBufferedImage = [ImageUtil]::getInstance_0().createBufferedImage_4($bufferedImageArray[$index], $newWidth, $newHeight, $true)
                $this.icon[$index] = [ImageIconUnique]::new().jinit_ImageIconUnique_2($iconBufferedImage, $index)
                $defaultListModel.addElement_1($this.icon[$index])
            }
            $this.imageJList.setModel_1($defaultListModel)
            $this.updateOnPropertiesChange_0()
        } catch {
            $jcaughtN76263 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN76263, [Exception])) {
                $e = $jcaughtN76263
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.INIT, $e)
            } else {
                throw $jcaughtN76263
            }
        }
    }
    [void] updateImage_0() {
        try {
            $bufferedImageArray = $this.getImageProcessorInput_0().getBufferedImageArray_0()
            $tempBufferedImageArray = [object[]]::new($bufferedImageArray.Length)
            $index = 0
            for (; ($index -lt $bufferedImageArray.Length); $index++) {
                $indexedImageIcon = $this.imageJList.getModel_0().getElementAt_1($index)
                $bufferedImage = [ImageUtil]::getInstance_0().createBufferedImage_4($bufferedImageArray[$indexedImageIcon.getId_0()], $this.imageUnifierProperties.getImageUnifierCell_0().getWidth_0(), $this.imageUnifierProperties.getImageUnifierCell_0().getHeight_0(), $false)
                $tempBufferedImageArray[$index] = $bufferedImage
            }
            $totalImages = ($this.imageUnifierProperties.getRows_0() * $this.imageUnifierProperties.getColumns_0())
            $averageRatio = $this.imagesRatioUtil.getAverage_2($tempBufferedImageArray, $totalImages)
            $averageRatioString = $averageRatio.toString_0()
            if (($averageRatioString.length_0() -gt 4)) {
                $averageRatioString = $averageRatioString.substring_2(0, 4)
            }
            $this.avgRatioJTextField.setText_1($averageRatioString)
            $this.fudgeItJButton.setEnabled_1($false)
            if ((-not $this.imagesRatioUtil.isEqual_2($tempBufferedImageArray, $totalImages))) {
                if ($this.isImageFillIn) {
                    $this.fudgeItJButton.setEnabled_1($true)
                }
            }
            $this.updateImage_1($tempBufferedImageArray)
        } catch {
            $jcaughtN77211 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN77211, [Exception])) {
                $e = $jcaughtN77211
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'updateImage', $e)
            } else {
                throw $jcaughtN77211
            }
        }
    }
    [void] updateImageWithFudgedImages_0() {
        try {
            $bufferedImageArray = $this.getImageProcessorInput_0().getBufferedImageArray_0()
            $tempBufferedImageArray = [object[]]::new($bufferedImageArray.Length)
            $index = 0
            for (; ($index -lt $bufferedImageArray.Length); $index++) {
                $indexedImageIcon = $this.imageJList.getModel_0().getElementAt_1($index)
                $bufferedImage = [ImageUtil]::getInstance_0().createBufferedImage_4($bufferedImageArray[$indexedImageIcon.getId_0()], $this.imageUnifierProperties.getImageUnifierCell_0().getWidth_0(), $this.imageUnifierProperties.getImageUnifierCell_0().getHeight_0(), $false)
                $tempBufferedImageArray[$index] = $bufferedImage
            }
            $totalImages = ($this.imageUnifierProperties.getRows_0() * $this.imageUnifierProperties.getColumns_0())
            $averageRatio = $this.imagesRatioUtil.getAverage_2($tempBufferedImageArray, $totalImages)
            $fudgedBufferedImageArray = $this.imagesRatioUtil.fudge_3($tempBufferedImageArray, $totalImages, $averageRatio)
            $this.updateImage_1($fudgedBufferedImageArray)
        } catch {
            $jcaughtN78289 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN78289, [Exception])) {
                $e = $jcaughtN78289
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'updateImageWithFudgedImages', $e)
            } else {
                throw $jcaughtN78289
            }
        }
    }
    [void] updateImage_1($tempBufferedImageArray) {
        $this.result = [ImageUnifierUtil]::getInstance_0().getImage_2($tempBufferedImageArray, $this.imageUnifierProperties)
        $image = [ImageIcon]::new().jinit_ImageIcon_1($this.result)
        $label = [JLabel]::new().jinit_JLabel_1($image)
        $this.jScrollPane2.getViewport_0().add_1($label)
        $this.updateUI_0()
    }
    [void] updateOnPropertiesChange_0() {
        if ((((($this.rowsJTextField.getText_0().length_0() -gt 0) -and ($this.columnsJTextField.getText_0().length_0() -gt 0)) -and ($this.cellWidthJTextField.getText_0().length_0() -gt 0)) -and ($this.cellHeightJTextField.getText_0().length_0() -gt 0))) {
            $this.imageUnifierProperties = [ImageUnifierProperties]::new().jinit_ImageUnifierProperties_0()
            $this.imageUnifierProperties.setRows_1($this.rowsJTextField.getText_0())
            $this.imageUnifierProperties.setColumns_1($this.columnsJTextField.getText_0())
            $imageUnifierCell = [ImageUnifierCell]::new().jinit_ImageUnifierCell_2($this.cellWidthJTextField.getText_0(), $this.cellHeightJTextField.getText_0())
            $this.imageUnifierProperties.setImageUnifierCell_1($imageUnifierCell)
            $cellRatio = (([double]($imageUnifierCell.getWidth_0()) / $imageUnifierCell.getHeight_0()))
            $cellRatioString = $cellRatio.toString_0()
            if (($cellRatioString.length_0() -gt 4)) {
                $cellRatioString = $cellRatioString.substring_2(0, 4)
            }
            $this.cellRatioJTextField.setText_1($cellRatioString)
            $this.updateImage_0()
        }
    }
    [void] initComponents_0() {
        $commonPhoneStrings = [CommonPhoneStrings]::getInstance_0()
        $this.jScrollPane1 = [JScrollPane]::new().jinit_JScrollPane_0()
        $this.imageJList = [JList]::new().jinit_JList_0()
        $this.jScrollPane2 = [JScrollPane]::new().jinit_JScrollPane_0()
        $this.jPanel1 = [JPanel]::new().jinit_JPanel_0()
        $this.jButton1 = [JButton]::new().jinit_JButton_0()
        $this.upJButton = [JButton]::new().jinit_JButton_0()
        $this.downJButton = [JButton]::new().jinit_JButton_0()
        $this.fudgeItJButton = [JButton]::new().jinit_JButton_0()
        $this.jLabel2 = [JLabel]::new().jinit_JLabel_0()
        $this.columnsJTextField = [JTextField]::new().jinit_JTextField_0()
        $this.jLabel1 = [JLabel]::new().jinit_JLabel_0()
        $this.rowsJTextField = [JTextField]::new().jinit_JTextField_0()
        $this.jLabel3 = [JLabel]::new().jinit_JLabel_0()
        $this.cellWidthJTextField = [JTextField]::new().jinit_JTextField_0()
        $this.jLabel4 = [JLabel]::new().jinit_JLabel_0()
        $this.cellHeightJTextField = [JTextField]::new().jinit_JTextField_0()
        $this.jLabel5 = [JLabel]::new().jinit_JLabel_0()
        $this.cellRatioJTextField = [JTextField]::new().jinit_JTextField_0()
        $this.jLabel6 = [JLabel]::new().jinit_JLabel_0()
        $this.avgRatioJTextField = [JTextField]::new().jinit_JTextField_0()
        $this.jButton2 = [JButton]::new().jinit_JButton_0()
        $this.jButtonOrder = [JButton]::new().jinit_JButton_0()
        $this.setMinimumSize_1([Dimension]::new().jinit_Dimension_2(500, 375))
        $this.setPreferredSize_1([Dimension]::new().jinit_Dimension_2(0, 0))
        $this.imageJList.setMinimumSize_1([Dimension]::new().jinit_Dimension_2(50, 0))
        $this.jScrollPane1.setViewportView_1($this.imageJList)
        $this.jButton1.setText_1('Save')
        $this.jButton1.addActionListener_1([ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_1]::new().jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_1_1($this))
        $this.upJButton.setText_1('Up')
        $this.upJButton.addActionListener_1([ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_2]::new().jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_2_1($this))
        $this.downJButton.setText_1('Down')
        $this.downJButton.addActionListener_1([ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_3]::new().jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_3_1($this))
        $this.fudgeItJButton.setText_1('Fudge It!')
        $this.fudgeItJButton.addActionListener_1([ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_4]::new().jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_4_1($this))
        $this.jLabel2.setText_1('Columns:')
        $this.columnsJTextField.setText_1($commonPhoneStrings.TWO)
        $this.columnsJTextField.addActionListener_1([ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_5]::new().jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_5_1($this))
        $this.columnsJTextField.addPropertyChangeListener_1([ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_6]::new().jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_6_1($this))
        $this.columnsJTextField.addKeyListener_1([ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_7]::new().jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_7_1($this))
        $this.jLabel1.setText_1('Rows:')
        $this.rowsJTextField.setText_1($commonPhoneStrings.TWO)
        $this.rowsJTextField.addActionListener_1([ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_8]::new().jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_8_1($this))
        $this.jLabel3.setText_1('Cell Width:')
        $this.cellWidthJTextField.setText_1('200')
        $this.cellWidthJTextField.addActionListener_1([ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_9]::new().jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_9_1($this))
        $this.jLabel4.setText_1('Cell Height:')
        $this.cellHeightJTextField.setText_1('150')
        $this.cellHeightJTextField.addActionListener_1([ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_10]::new().jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_10_1($this))
        $this.jLabel5.setText_1('Cell Ratio:')
        $this.cellRatioJTextField.setEditable_1($false)
        $this.jLabel6.setText_1('Avg Image Ratio:')
        $this.avgRatioJTextField.setEditable_1($false)
        $this.jButton2.setText_1($this.commonStrings.UPDATE)
        $this.jButton2.addActionListener_1([ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_11]::new().jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_11_1($this))
        $this.jButtonOrder.setText_1('Order')
        $this.jButtonOrder.addActionListener_1([ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_12]::new().jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_12_1($this))
        $jPanel1Layout = [GroupLayout]::new().jinit_GroupLayout_1($this.jPanel1)
        $this.jPanel1.setLayout_1($jPanel1Layout)
        $jPanel1Layout.setHorizontalGroup_1($jPanel1Layout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGroup_2([GroupLayout]::Alignment.TRAILING, $jPanel1Layout.createSequentialGroup_0().addContainerGap_0().addGroup_1($jPanel1Layout.createParallelGroup_1([GroupLayout]::Alignment.TRAILING).addComponent_4($this.jButton1, [GroupLayout]::DEFAULT_SIZE, 151, [JShort]::MAX_VALUE).addGroup_1($jPanel1Layout.createSequentialGroup_0().addComponent_4($this.upJButton, [GroupLayout]::PREFERRED_SIZE, 71, [GroupLayout]::PREFERRED_SIZE).addPreferredGap_3([LayoutStyle]::ComponentPlacement.RELATED, 10, [JShort]::MAX_VALUE).addComponent_4($this.downJButton, [GroupLayout]::PREFERRED_SIZE, 70, [GroupLayout]::PREFERRED_SIZE)).addComponent_5($this.fudgeItJButton, [GroupLayout]::Alignment.LEADING, [GroupLayout]::DEFAULT_SIZE, 151, [JShort]::MAX_VALUE).addGroup_2([GroupLayout]::Alignment.LEADING, $jPanel1Layout.createSequentialGroup_0().addComponent_1($this.jLabel3).addPreferredGap_3([LayoutStyle]::ComponentPlacement.RELATED, 99, [GroupLayout]::PREFERRED_SIZE)).addGroup_2([GroupLayout]::Alignment.LEADING, $jPanel1Layout.createSequentialGroup_0().addComponent_1($this.jLabel4).addPreferredGap_3([LayoutStyle]::ComponentPlacement.RELATED, 96, [GroupLayout]::PREFERRED_SIZE)).addComponent_5($this.avgRatioJTextField, [GroupLayout]::Alignment.LEADING, [GroupLayout]::DEFAULT_SIZE, 151, [JShort]::MAX_VALUE).addComponent_5($this.jLabel6, [GroupLayout]::Alignment.LEADING, [GroupLayout]::DEFAULT_SIZE, 151, [JShort]::MAX_VALUE).addComponent_5($this.cellRatioJTextField, [GroupLayout]::Alignment.LEADING, [GroupLayout]::DEFAULT_SIZE, 151, [JShort]::MAX_VALUE).addComponent_5($this.jLabel5, [GroupLayout]::Alignment.LEADING, [GroupLayout]::DEFAULT_SIZE, 151, [JShort]::MAX_VALUE).addComponent_5($this.cellHeightJTextField, [GroupLayout]::Alignment.LEADING, [GroupLayout]::DEFAULT_SIZE, 151, [JShort]::MAX_VALUE).addComponent_5($this.cellWidthJTextField, [GroupLayout]::Alignment.LEADING, [GroupLayout]::DEFAULT_SIZE, 151, [JShort]::MAX_VALUE).addComponent_5($this.jButton2, [GroupLayout]::Alignment.LEADING, [GroupLayout]::DEFAULT_SIZE, 151, [JShort]::MAX_VALUE).addGroup_2([GroupLayout]::Alignment.LEADING, $jPanel1Layout.createSequentialGroup_0().addGroup_1($jPanel1Layout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addComponent_1($this.jLabel2).addComponent_1($this.jLabel1)).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addGroup_1($jPanel1Layout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addComponent_4($this.rowsJTextField, [GroupLayout]::DEFAULT_SIZE, 103, [JShort]::MAX_VALUE).addGroup_1($jPanel1Layout.createSequentialGroup_0().addComponent_4($this.columnsJTextField, [GroupLayout]::DEFAULT_SIZE, 102, [JShort]::MAX_VALUE).addGap_3(1, 1, 1)))).addComponent_4($this.jButtonOrder, [GroupLayout]::DEFAULT_SIZE, 151, [JShort]::MAX_VALUE)).addContainerGap_0()))
        $jPanel1Layout.setVerticalGroup_1($jPanel1Layout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGroup_1($jPanel1Layout.createSequentialGroup_0().addContainerGap_0().addComponent_1($this.jButton1).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addGroup_1($jPanel1Layout.createParallelGroup_1([GroupLayout]::Alignment.BASELINE).addComponent_1($this.upJButton).addComponent_1($this.downJButton)).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addComponent_1($this.jButtonOrder).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addComponent_1($this.fudgeItJButton).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addGroup_1($jPanel1Layout.createParallelGroup_1([GroupLayout]::Alignment.BASELINE).addComponent_1($this.jLabel2).addComponent_4($this.columnsJTextField, [GroupLayout]::PREFERRED_SIZE, [GroupLayout]::DEFAULT_SIZE, [GroupLayout]::PREFERRED_SIZE)).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addGroup_1($jPanel1Layout.createParallelGroup_1([GroupLayout]::Alignment.BASELINE).addComponent_1($this.jLabel1).addComponent_4($this.rowsJTextField, [GroupLayout]::PREFERRED_SIZE, [GroupLayout]::DEFAULT_SIZE, [GroupLayout]::PREFERRED_SIZE)).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addComponent_1($this.jLabel3).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addComponent_4($this.cellWidthJTextField, [GroupLayout]::PREFERRED_SIZE, [GroupLayout]::DEFAULT_SIZE, [GroupLayout]::PREFERRED_SIZE).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addComponent_1($this.jLabel4).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addComponent_4($this.cellHeightJTextField, [GroupLayout]::PREFERRED_SIZE, [GroupLayout]::DEFAULT_SIZE, [GroupLayout]::PREFERRED_SIZE).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addComponent_1($this.jButton2).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addComponent_1($this.jLabel5).addPreferredGap_3([LayoutStyle]::ComponentPlacement.RELATED, [GroupLayout]::DEFAULT_SIZE, [JShort]::MAX_VALUE).addComponent_4($this.cellRatioJTextField, [GroupLayout]::PREFERRED_SIZE, [GroupLayout]::DEFAULT_SIZE, [GroupLayout]::PREFERRED_SIZE).addGap_3(7, 7, 7).addComponent_1($this.jLabel6).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addComponent_4($this.avgRatioJTextField, [GroupLayout]::PREFERRED_SIZE, [GroupLayout]::DEFAULT_SIZE, [GroupLayout]::PREFERRED_SIZE).addGap_3(66, 66, 66)))
        $layout = [GroupLayout]::new().jinit_GroupLayout_1($this)
        $this.setLayout_1($layout)
        $layout.setHorizontalGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGroup_1($layout.createSequentialGroup_0().addComponent_4($this.jScrollPane1, [GroupLayout]::PREFERRED_SIZE, 84, [GroupLayout]::PREFERRED_SIZE).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addComponent_4($this.jPanel1, [GroupLayout]::PREFERRED_SIZE, [GroupLayout]::DEFAULT_SIZE, [GroupLayout]::PREFERRED_SIZE).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addComponent_4($this.jScrollPane2, [GroupLayout]::DEFAULT_SIZE, 527, [JShort]::MAX_VALUE)))
        $layout.setVerticalGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGroup_2([GroupLayout]::Alignment.TRAILING, $layout.createSequentialGroup_0().addGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.TRAILING).addComponent_5($this.jPanel1, [GroupLayout]::Alignment.LEADING, 0, 445, [JShort]::MAX_VALUE).addComponent_5($this.jScrollPane2, [GroupLayout]::Alignment.LEADING, [GroupLayout]::DEFAULT_SIZE, 445, [JShort]::MAX_VALUE).addComponent_5($this.jScrollPane1, [GroupLayout]::Alignment.LEADING, [GroupLayout]::DEFAULT_SIZE, 445, [JShort]::MAX_VALUE)).addContainerGap_0()))
    }
    [void] jButton2ActionPerformed_1($evt) {
        $this.updateOnPropertiesChange_0()
    }
    [void] columnsJTextFieldKeyPressed_1($evt) {
    }
    [void] columnsJTextFieldKeyTyped_1($evt) {
    }
    [void] columnsJTextFieldPropertyChange_1($evt) {
    }
    [void] fudgeItJButtonActionPerformed_1($evt) {
        $this.updateImageWithFudgedImages_0()
    }
    [void] cellHeightJTextFieldActionPerformed_1($evt) {
        $this.updateOnPropertiesChange_0()
    }
    [void] cellWidthJTextFieldActionPerformed_1($evt) {
        $this.updateOnPropertiesChange_0()
    }
    [void] columnsJTextFieldActionPerformed_1($evt) {
        $this.updateOnPropertiesChange_0()
    }
    [void] rowsJTextFieldActionPerformed_1($evt) {
        $this.updateOnPropertiesChange_0()
    }
    [void] jButton1ActionPerformed_1($evt) {
        try {
            $fileArray = $this.imageProcessorInput.getFiles_0()
            $file = $fileArray[0]
            $filePath = $file.getAbsolutePath_0()
            $extensionIndex = $filePath.indexOf_1($this.imageStrings.PNG_EXTENSION)
            $filePath = [StringMaker]::new().jinit_StringMaker_0().append_1($filePath.substring_2(0, $extensionIndex)).append_1([CommonSeps]::getInstance_0().UNDERSCORE).appendint_1([JR]::d2i($this.imageUnifierProperties.getColumns_0())).append_1('_By_').appendint_1([JR]::d2i($this.imageUnifierProperties.getRows_0())).append_1('_Unified').append_1($this.imageStrings.PNG_EXTENSION).toString_0()
            $this.logUtil.putF_3(('New File Path: ' + $filePath), $this, [StringUtil]::getInstance_0().EMPTY_STRING)
            $outputFile = [File]::new().jinit_File_1($filePath)
            [ImagePersistanceUtil]::getInstance_0().saveWithBatik_2([FileWrapperUtil]::wrapFile_1($outputFile), $this.result)
        } catch {
            $jcaughtN86984 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN86984, [Exception])) {
                $e = $jcaughtN86984
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'jButton1ActionPerformed', $e)
            } else {
                throw $jcaughtN86984
            }
        }
    }
    [void] downJButtonActionPerformed_1($evt) {
        $index = $this.imageJList.getSelectedIndex_0()
        $defaultListModel = $this.imageJList.getModel_0()
        if ((($index -ge 0) -and ([JR]::i32($index + 1) -lt $defaultListModel.size_0()))) {
            $indexedImageIcon = $defaultListModel.remove_1($index)
            $defaultListModel.insertElementAt_2($indexedImageIcon, [JR]::i32($index + 1))
            $this.imageJList.setSelectedIndex_1([JR]::i32($index + 1))
            $this.updateImage_0()
        }
    }
    [void] upJButtonActionPerformed_1($evt) {
        $index = $this.imageJList.getSelectedIndex_0()
        if (($index -gt 0)) {
            $defaultListModel = $this.imageJList.getModel_0()
            $indexedImageIcon = $defaultListModel.remove_1($index)
            $defaultListModel.insertElementAt_2($indexedImageIcon, [JR]::i32($index - 1))
            $this.imageJList.setSelectedIndex_1([JR]::i32($index - 1))
            $this.updateImage_0()
        }
    }
    [void] jButtonOrderActionPerformed_1($evt) {
        $defaultListModel = $this.imageJList.getModel_0()
        $size = $defaultListModel.size_0()
        $last = [JR]::i32($size - 1)
        $index = $last
        for (; ($index -ge 0); $index--) {
            $indexedImageIcon = $defaultListModel.remove_1($last)
            $defaultListModel.insertElementAt_2($indexedImageIcon, [JR]::i32($last - $index))
        }
        if (($size -gt 0)) {
            $this.imageJList.setSelectedIndex_1(0)
            $this.updateImage_0()
        }
    }
    [object] getImageProcessorInput_0() {
        return $this.imageProcessorInput
        return $null
    }
    [void] setImageProcessorInput_1($imageProcessorInput_l) {
        $this.imageProcessorInput = $imageProcessorInput_l
        $this.init_0()
    }
}

class ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_1 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_1() {
    }
        [object] jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_1_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_1()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.jButton1ActionPerformed_1($evt)
        }
}

class ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_2 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_2() {
    }
        [object] jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_2_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_2()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.upJButtonActionPerformed_1($evt)
        }
}

class ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_3 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_3() {
    }
        [object] jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_3_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_3()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.downJButtonActionPerformed_1($evt)
        }
}

class ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_4 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_4() {
    }
        [object] jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_4_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_4()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.fudgeItJButtonActionPerformed_1($evt)
        }
}

class ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_5 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_5() {
    }
        [object] jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_5_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_5()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.columnsJTextFieldActionPerformed_1($evt)
        }
}

class ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_6 : JObject {
    static [string] $jinterfaces = ' PropertyChangeListener '
    [object] $jouter = $null

    [void] initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_6() {
    }
        [object] jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_6_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_6()
            $this.jouter = $jouter_l
            return $this
        }
        [void] propertyChange_1($evt) {
            $this.jouter.columnsJTextFieldPropertyChange_1($evt)
        }
}

class ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_7 : KeyAdapter {
    [object] $jouter = $null

    [void] initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_7() {
    }
        [object] jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_7_1($jouter_l) {
            $this.jinit_KeyAdapter_0()
            $this.initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_7()
            $this.jouter = $jouter_l
            return $this
        }
        [void] keyPressed_1($evt) {
            $this.jouter.columnsJTextFieldKeyPressed_1($evt)
        }
        [void] keyTyped_1($evt) {
            $this.jouter.columnsJTextFieldKeyTyped_1($evt)
        }
}

class ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_8 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_8() {
    }
        [object] jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_8_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_8()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.rowsJTextFieldActionPerformed_1($evt)
        }
}

class ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_9 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_9() {
    }
        [object] jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_9_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_9()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.cellWidthJTextFieldActionPerformed_1($evt)
        }
}

class ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_10 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_10() {
    }
        [object] jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_10_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_10()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.cellHeightJTextFieldActionPerformed_1($evt)
        }
}

class ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_11 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_11() {
    }
        [object] jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_11_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_11()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.jButton2ActionPerformed_1($evt)
        }
}

class ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_12 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_12() {
    }
        [object] jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_12_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_12()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.jButtonOrderActionPerformed_1($evt)
        }
}


