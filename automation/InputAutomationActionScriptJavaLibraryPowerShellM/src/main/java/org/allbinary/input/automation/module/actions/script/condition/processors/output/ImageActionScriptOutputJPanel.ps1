# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.actions.script.condition.processors.output

class ImageActionScriptOutputJPanel : JPanel {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $capturedImageActionScriptOutputInterface = $null
    [object] $capturedImageActionJButton = $null
    [object] $capturedImageActionJDialog = $null
    [object] $displayJCheckBox = $null
    [object] $itemTypesJList = $null
    [object] $jLabel1 = $null
    [object] $jScrollPane1 = $null
    [object] $okJButton = $null
    [object] $saveJCheckBox = $null
    [object] $titleJLabel = $null

    [void] initFields_ImageActionScriptOutputJPanel() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_ImageActionScriptOutputJPanel_1($capturedImageActionScriptOutputInterface_l) {
        $this.jinit_JPanel_0()
        $this.initFields_ImageActionScriptOutputJPanel()
        $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.CONSTRUCTOR)
        $this.initComponents_0()
        $this.capturedImageActionScriptOutputInterface = $capturedImageActionScriptOutputInterface_l
        $this.set_0()
        return $this
    }
    [void] set_0() {
        $this.setImageTypeJlistModel_0()
        $imageTypes = $this.capturedImageActionScriptOutputInterface.getImageTypes_0()
        $vector = $imageTypes.getVector_0()
        $selectedArray = [int[]]::new($vector.size_0())
        $size = $vector.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $imageType = $vector.get_1($index)
            $selectedArray[($index++)] = $imageType.getIndex_0()
        }
        $this.itemTypesJList.setSelectedIndices_1($selectedArray)
        if ($this.capturedImageActionScriptOutputInterface.isSaved_0()) {
            $this.saveJCheckBox.setSelected_1($true)
        }
        if ($this.capturedImageActionScriptOutputInterface.isSaved_0()) {
            $this.displayJCheckBox.setSelected_1($true)
        }
        $this.capturedImageActionScriptOutputInterface.log_0()
    }
    [void] update_0() {
        $anyType = $this.itemTypesJList.getSelectedValues_0()
        $imageTypes = [ImageTypes]::valueOf_1($anyType)
        $this.capturedImageActionScriptOutputInterface.setImageTypes_1($imageTypes)
        if ($this.saveJCheckBox.isSelected_0()) {
            $this.capturedImageActionScriptOutputInterface.setSaved_1($true)
        } else {
            $this.capturedImageActionScriptOutputInterface.setSaved_1($false)
        }
        if ($this.displayJCheckBox.isSelected_0()) {
            $this.capturedImageActionScriptOutputInterface.setDisplay_1($true)
        } else {
            $this.capturedImageActionScriptOutputInterface.setDisplay_1($false)
        }
        $this.capturedImageActionScriptOutputInterface.log_0()
    }
    [void] setImageTypeJlistModel_0() {
        $defaultListModel = [DefaultListModel]::new().jinit_DefaultListModel_0()
        $vector = [InputImageType]::getAllAsVector_0()
        $size = $vector.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $imageType = $vector.get_1($index)
            $defaultListModel.addElement_1($imageType.getName_0())
        }
        $this.itemTypesJList.setModel_1($defaultListModel)
    }
    [object] getCapturedImageActionJDialog_0() {
        return $this.capturedImageActionJDialog
        return $null
    }
    [void] setCapturedImageActionJDialog_1($capturedImageActionJDialog_l) {
        $this.capturedImageActionJDialog = $capturedImageActionJDialog_l
    }
    [void] initComponents_0() {
        $this.capturedImageActionJDialog = [JDialog]::new().jinit_JDialog_0()
        $this.titleJLabel = [JLabel]::new().jinit_JLabel_0()
        $this.okJButton = [JButton]::new().jinit_JButton_0()
        $this.saveJCheckBox = [JCheckBox]::new().jinit_JCheckBox_0()
        $this.displayJCheckBox = [JCheckBox]::new().jinit_JCheckBox_0()
        $this.jScrollPane1 = [JScrollPane]::new().jinit_JScrollPane_0()
        $this.itemTypesJList = [JList]::new().jinit_JList_0()
        $this.capturedImageActionJButton = [JButton]::new().jinit_JButton_0()
        $this.jLabel1 = [JLabel]::new().jinit_JLabel_0()
        $this.capturedImageActionJDialog.setMinimumSize_1([Dimension]::new().jinit_Dimension_2(250, 250))
        $this.titleJLabel.setText_1('Image Output Options')
        $this.okJButton.setText_1('OK')
        $this.okJButton.addActionListener_1([ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_1]::new().jinit_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_1_1($this))
        $this.saveJCheckBox.setText_1('Save To File')
        $this.saveJCheckBox.setBorder_1([BorderFactory]::createEmptyBorder_4(0, 0, 0, 0))
        $this.saveJCheckBox.setMargin_1([Insets]::new().jinit_Insets_4(0, 0, 0, 0))
        $this.displayJCheckBox.setText_1('Display')
        $this.displayJCheckBox.setBorder_1([BorderFactory]::createEmptyBorder_4(0, 0, 0, 0))
        $this.displayJCheckBox.setMargin_1([Insets]::new().jinit_Insets_4(0, 0, 0, 0))
        $this.displayJCheckBox.addActionListener_1([ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_2]::new().jinit_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_2_1($this))
        $this.itemTypesJList.setModel_1([ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_3]::new().jinit_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_3_0())
        $this.jScrollPane1.setViewportView_1($this.itemTypesJList)
        $capturedImageActionJDialogLayout = [GroupLayout]::new().jinit_GroupLayout_1($this.capturedImageActionJDialog.getContentPane_0())
        $this.capturedImageActionJDialog.getContentPane_0().setLayout_1($capturedImageActionJDialogLayout)
        $capturedImageActionJDialogLayout.setHorizontalGroup_1($capturedImageActionJDialogLayout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGroup_1($capturedImageActionJDialogLayout.createSequentialGroup_0().addGroup_1($capturedImageActionJDialogLayout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGroup_1($capturedImageActionJDialogLayout.createSequentialGroup_0().addGap_3(61, 61, 61).addComponent_1($this.titleJLabel)).addGroup_1($capturedImageActionJDialogLayout.createSequentialGroup_0().addContainerGap_0().addGroup_1($capturedImageActionJDialogLayout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGroup_1($capturedImageActionJDialogLayout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addComponent_1($this.displayJCheckBox).addComponent_2($this.saveJCheckBox, [GroupLayout]::Alignment.TRAILING)).addGroup_1($capturedImageActionJDialogLayout.createSequentialGroup_0().addGap_3(84, 84, 84).addComponent_1($this.okJButton)))).addGroup_1($capturedImageActionJDialogLayout.createSequentialGroup_0().addContainerGap_0().addComponent_4($this.jScrollPane1, [GroupLayout]::DEFAULT_SIZE, 216, [JShort]::MAX_VALUE))).addContainerGap_0()))
        $capturedImageActionJDialogLayout.setVerticalGroup_1($capturedImageActionJDialogLayout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGroup_1($capturedImageActionJDialogLayout.createSequentialGroup_0().addComponent_1($this.titleJLabel).addGap_3(5, 5, 5).addComponent_4($this.jScrollPane1, [GroupLayout]::DEFAULT_SIZE, 105, [JShort]::MAX_VALUE).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addComponent_1($this.saveJCheckBox).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addComponent_1($this.displayJCheckBox).addGap_3(9, 9, 9).addComponent_1($this.okJButton).addContainerGap_0()))
        $this.setMinimumSize_1([Dimension]::new().jinit_Dimension_2(100, 0))
        $this.capturedImageActionJButton.setText_1('Edit')
        $this.capturedImageActionJButton.addActionListener_1([ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_4]::new().jinit_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_4_1($this))
        $this.jLabel1.setText_1('Capture Image:')
        $layout = [GroupLayout]::new().jinit_GroupLayout_1($this)
        $this.setLayout_1($layout)
        $layout.setHorizontalGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGroup_1($layout.createSequentialGroup_0().addComponent_1($this.jLabel1).addPreferredGap_3([LayoutStyle]::ComponentPlacement.RELATED, [GroupLayout]::DEFAULT_SIZE, [JShort]::MAX_VALUE).addComponent_1($this.capturedImageActionJButton)))
        $layout.setVerticalGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.BASELINE).addComponent_1($this.jLabel1).addComponent_1($this.capturedImageActionJButton)))
    }
    [void] displayJCheckBoxActionPerformed_1($evt) {
    }
    [void] okJButtonActionPerformed_1($evt) {
        $this.update_0()
        $this.getCapturedImageActionJDialog_0().setVisible_1($false)
    }
    [void] capturedImageActionJButtonActionPerformed_1($evt) {
        $this.getCapturedImageActionJDialog_0().setVisible_1($true)
    }
}

class ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_1 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_1() {
    }
        [object] jinit_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_1_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_1()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.okJButtonActionPerformed_1($evt)
        }
}

class ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_2 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_2() {
    }
        [object] jinit_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_2_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_2()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.displayJCheckBoxActionPerformed_1($evt)
        }
}

class ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_3 : AbstractListModel {
    [object] $strings = $null

    [void] initFields_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_3() {
    }
        [object] jinit_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_3_0() {
            $this.jinit_AbstractListModel_0()
            $this.initFields_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_3()
            $this.strings = [object[]]@('Item 1', 'Item 2', 'Item 3', 'Item 4', 'Item 5')
            return $this
        }
        [object] getSize_0() {
            return $this.strings.Length
            return $null
        }
        [object] getElementAt_1($i) {
            return $this.strings[$i]
            return $null
        }
}

class ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_4 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_4() {
    }
        [object] jinit_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_4_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_4()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.capturedImageActionJButtonActionPerformed_1($evt)
        }
}


