# Generated Code Do Not Modify
# package org.allbinary.image.gui

class ImageAnalysisResultsJPanel : JPanel {
    [object] $avgBlueJTextField = $null
    [object] $avgGreenJTextField = $null
    [object] $avgRedJTextField = $null
    [object] $jComboBox1 = $null
    [object] $jLabel1 = $null
    [object] $jLabel10 = $null
    [object] $jLabel11 = $null
    [object] $jLabel12 = $null
    [object] $jLabel13 = $null
    [object] $jLabel2 = $null
    [object] $jLabel3 = $null
    [object] $jLabel4 = $null
    [object] $jLabel5 = $null
    [object] $jLabel6 = $null
    [object] $jLabel7 = $null
    [object] $jLabel8 = $null
    [object] $jLabel9 = $null
    [object] $matchingPixelsJTextField = $null
    [object] $maxBlueJTextField = $null
    [object] $maxGreenJTextField = $null
    [object] $maxRedJTextField = $null
    [object] $minBlueJTextField = $null
    [object] $minGreenJTextField = $null
    [object] $minRedJTextField = $null
    [object] $percentMatchingJTextField = $null
    [object] $totalPixelsJTextField = $null

    [void] initFields_ImageAnalysisResultsJPanel() {
    }
    [object] jinit_ImageAnalysisResultsJPanel_1($imageAnalysisResultsArray) {
        $this.jinit_JPanel_0()
        $this.initFields_ImageAnalysisResultsJPanel()
        $this.initComponents_0()
        $imageAnalysisResults = $imageAnalysisResultsArray[0]
        $this.updateImageColorRangeResults_1($imageAnalysisResults)
        return $this
    }
    [void] initComponents_0() {
        $this.jLabel1 = [JLabel]::new().jinit_JLabel_0()
        $this.jLabel2 = [JLabel]::new().jinit_JLabel_0()
        $this.jLabel3 = [JLabel]::new().jinit_JLabel_0()
        $this.percentMatchingJTextField = [JTextField]::new().jinit_JTextField_0()
        $this.totalPixelsJTextField = [JTextField]::new().jinit_JTextField_0()
        $this.matchingPixelsJTextField = [JTextField]::new().jinit_JTextField_0()
        $this.jComboBox1 = [JComboBox]::new().jinit_JComboBox_0()
        $this.jLabel4 = [JLabel]::new().jinit_JLabel_0()
        $this.jLabel5 = [JLabel]::new().jinit_JLabel_0()
        $this.jLabel6 = [JLabel]::new().jinit_JLabel_0()
        $this.jLabel7 = [JLabel]::new().jinit_JLabel_0()
        $this.avgRedJTextField = [JTextField]::new().jinit_JTextField_0()
        $this.avgGreenJTextField = [JTextField]::new().jinit_JTextField_0()
        $this.avgBlueJTextField = [JTextField]::new().jinit_JTextField_0()
        $this.minGreenJTextField = [JTextField]::new().jinit_JTextField_0()
        $this.jLabel8 = [JLabel]::new().jinit_JLabel_0()
        $this.jLabel9 = [JLabel]::new().jinit_JLabel_0()
        $this.jLabel10 = [JLabel]::new().jinit_JLabel_0()
        $this.minRedJTextField = [JTextField]::new().jinit_JTextField_0()
        $this.minBlueJTextField = [JTextField]::new().jinit_JTextField_0()
        $this.jLabel11 = [JLabel]::new().jinit_JLabel_0()
        $this.jLabel12 = [JLabel]::new().jinit_JLabel_0()
        $this.jLabel13 = [JLabel]::new().jinit_JLabel_0()
        $this.maxRedJTextField = [JTextField]::new().jinit_JTextField_0()
        $this.maxGreenJTextField = [JTextField]::new().jinit_JTextField_0()
        $this.maxBlueJTextField = [JTextField]::new().jinit_JTextField_0()
        $this.jLabel1.setText_1('Matching Pixels:')
        $this.jLabel2.setText_1('Total Pixels:')
        $this.jLabel3.setText_1('Percent Matching:')
        $this.percentMatchingJTextField.setEditable_1($false)
        $this.totalPixelsJTextField.setEditable_1($false)
        $this.matchingPixelsJTextField.setEditable_1($false)
        $this.jComboBox1.setModel_1([DefaultComboBoxModel]::new().jinit_DefaultComboBoxModel_1([object[]]@(,([CommonPhoneStrings]::getInstance_0().ONE))))
        $this.jComboBox1.setEnabled_1($false)
        $this.jLabel4.setText_1('Image:')
        $this.jLabel5.setText_1('Average Red:')
        $this.jLabel6.setText_1('Average Green:')
        $this.jLabel7.setText_1('Average Blue:')
        $this.avgRedJTextField.setEditable_1($false)
        $this.avgGreenJTextField.setEditable_1($false)
        $this.avgBlueJTextField.setEditable_1($false)
        $this.minGreenJTextField.setEditable_1($false)
        $this.jLabel8.setText_1('Min Red:')
        $this.jLabel9.setText_1('Min Green:')
        $this.jLabel10.setText_1('Min Blue:')
        $this.minRedJTextField.setEditable_1($false)
        $this.minBlueJTextField.setEditable_1($false)
        $this.jLabel11.setText_1('Max Red:')
        $this.jLabel12.setText_1('Max Green:')
        $this.jLabel13.setText_1('Max Blue:')
        $this.maxRedJTextField.setEditable_1($false)
        $this.maxGreenJTextField.setEditable_1($false)
        $this.maxBlueJTextField.setEditable_1($false)
        $layout = [GroupLayout]::new().jinit_GroupLayout_1($this)
        $this.setLayout_1($layout)
        $layout.setHorizontalGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGroup_1($layout.createSequentialGroup_0().addContainerGap_0().addGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addComponent_1($this.jLabel3).addComponent_1($this.jLabel2).addComponent_1($this.jLabel1).addComponent_1($this.jLabel5).addComponent_1($this.jLabel6).addComponent_1($this.jLabel7).addComponent_1($this.jLabel4)).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addComponent_4($this.jComboBox1, [GroupLayout]::PREFERRED_SIZE, 81, [GroupLayout]::PREFERRED_SIZE).addComponent_4($this.avgBlueJTextField, [GroupLayout]::DEFAULT_SIZE, 81, [JShort]::MAX_VALUE).addComponent_4($this.avgGreenJTextField, [GroupLayout]::DEFAULT_SIZE, 81, [JShort]::MAX_VALUE).addComponent_4($this.avgRedJTextField, [GroupLayout]::DEFAULT_SIZE, 81, [JShort]::MAX_VALUE).addComponent_4($this.totalPixelsJTextField, [GroupLayout]::DEFAULT_SIZE, 81, [JShort]::MAX_VALUE).addComponent_4($this.percentMatchingJTextField, [GroupLayout]::DEFAULT_SIZE, 81, [JShort]::MAX_VALUE).addComponent_4($this.matchingPixelsJTextField, [GroupLayout]::DEFAULT_SIZE, 81, [JShort]::MAX_VALUE)).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addComponent_1($this.jLabel12).addComponent_1($this.jLabel13).addComponent_1($this.jLabel8).addComponent_1($this.jLabel9).addComponent_1($this.jLabel10).addComponent_1($this.jLabel11)).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addComponent_4($this.minRedJTextField, [GroupLayout]::PREFERRED_SIZE, 82, [GroupLayout]::PREFERRED_SIZE).addComponent_4($this.maxGreenJTextField, [GroupLayout]::PREFERRED_SIZE, 82, [GroupLayout]::PREFERRED_SIZE).addComponent_4($this.minGreenJTextField, [GroupLayout]::PREFERRED_SIZE, 82, [GroupLayout]::PREFERRED_SIZE).addComponent_4($this.minBlueJTextField, [GroupLayout]::PREFERRED_SIZE, 82, [GroupLayout]::PREFERRED_SIZE).addComponent_4($this.maxRedJTextField, [GroupLayout]::PREFERRED_SIZE, 82, [GroupLayout]::PREFERRED_SIZE).addComponent_4($this.maxBlueJTextField, [GroupLayout]::PREFERRED_SIZE, 82, [GroupLayout]::PREFERRED_SIZE)).addContainerGap_2(18, [JShort]::MAX_VALUE)))
        $layout.setVerticalGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGroup_1($layout.createSequentialGroup_0().addGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.BASELINE).addComponent_1($this.jLabel4).addComponent_4($this.jComboBox1, [GroupLayout]::PREFERRED_SIZE, [GroupLayout]::DEFAULT_SIZE, [GroupLayout]::PREFERRED_SIZE)).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.BASELINE).addComponent_1($this.jLabel1).addComponent_4($this.matchingPixelsJTextField, [GroupLayout]::PREFERRED_SIZE, [GroupLayout]::DEFAULT_SIZE, [GroupLayout]::PREFERRED_SIZE).addComponent_1($this.jLabel8).addComponent_4($this.minRedJTextField, [GroupLayout]::PREFERRED_SIZE, [GroupLayout]::DEFAULT_SIZE, [GroupLayout]::PREFERRED_SIZE)).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.BASELINE).addComponent_1($this.jLabel2).addComponent_4($this.totalPixelsJTextField, [GroupLayout]::PREFERRED_SIZE, [GroupLayout]::DEFAULT_SIZE, [GroupLayout]::PREFERRED_SIZE).addComponent_1($this.jLabel9).addComponent_4($this.minGreenJTextField, [GroupLayout]::PREFERRED_SIZE, [GroupLayout]::DEFAULT_SIZE, [GroupLayout]::PREFERRED_SIZE)).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.BASELINE).addComponent_1($this.jLabel3).addComponent_4($this.percentMatchingJTextField, [GroupLayout]::PREFERRED_SIZE, [GroupLayout]::DEFAULT_SIZE, [GroupLayout]::PREFERRED_SIZE).addComponent_1($this.jLabel10).addComponent_4($this.minBlueJTextField, [GroupLayout]::PREFERRED_SIZE, [GroupLayout]::DEFAULT_SIZE, [GroupLayout]::PREFERRED_SIZE)).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.BASELINE).addComponent_1($this.jLabel5).addComponent_4($this.avgRedJTextField, [GroupLayout]::PREFERRED_SIZE, [GroupLayout]::DEFAULT_SIZE, [GroupLayout]::PREFERRED_SIZE).addComponent_1($this.jLabel11).addComponent_4($this.maxRedJTextField, [GroupLayout]::PREFERRED_SIZE, [GroupLayout]::DEFAULT_SIZE, [GroupLayout]::PREFERRED_SIZE)).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.BASELINE).addComponent_1($this.jLabel6).addComponent_4($this.avgGreenJTextField, [GroupLayout]::PREFERRED_SIZE, [GroupLayout]::DEFAULT_SIZE, [GroupLayout]::PREFERRED_SIZE).addComponent_4($this.maxGreenJTextField, [GroupLayout]::PREFERRED_SIZE, [GroupLayout]::DEFAULT_SIZE, [GroupLayout]::PREFERRED_SIZE).addComponent_1($this.jLabel12)).addPreferredGap_1([LayoutStyle]::ComponentPlacement.RELATED).addGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.BASELINE).addComponent_1($this.jLabel7).addComponent_4($this.avgBlueJTextField, [GroupLayout]::PREFERRED_SIZE, [GroupLayout]::DEFAULT_SIZE, [GroupLayout]::PREFERRED_SIZE).addComponent_1($this.jLabel13).addComponent_4($this.maxBlueJTextField, [GroupLayout]::PREFERRED_SIZE, [GroupLayout]::DEFAULT_SIZE, [GroupLayout]::PREFERRED_SIZE))))
    }
    [void] updateImageColorRangeResults_1($imageAnalysisResults) {
        $imageColorRangeResults = $imageAnalysisResults.getImageColorRangeResults_0()
        $this.matchingPixelsJTextField.setText_1($imageColorRangeResults.getMatchingPixelsChecked_0().toString_0())
        $this.totalPixelsJTextField.setText_1($imageColorRangeResults.getTotalPixelsChecked_0().toString_0())
        $this.percentMatchingJTextField.setText_1([JR]::f32($imageColorRangeResults.getPercent_0()).toString_0())
        $imageColorResults = $imageAnalysisResults.getImageColorResults_0()
        $this.avgRedJTextField.setText_1([JR]::f32($imageColorResults.getColorAverage_0().getAvgRed_0()).toString_0())
        $this.avgGreenJTextField.setText_1([JR]::f32($imageColorResults.getColorAverage_0().getAvgGreen_0()).toString_0())
        $this.avgBlueJTextField.setText_1([JR]::f32($imageColorResults.getColorAverage_0().getAvgBlue_0()).toString_0())
        $this.minRedJTextField.setText_1($imageColorResults.getColorRange_0().getMinRed_0().toString_0())
        $this.minGreenJTextField.setText_1($imageColorResults.getColorRange_0().getMinGreen_0().toString_0())
        $this.minBlueJTextField.setText_1($imageColorResults.getColorRange_0().getMinBlue_0().toString_0())
        $this.maxRedJTextField.setText_1($imageColorResults.getColorRange_0().getMaxRed_0().toString_0())
        $this.maxGreenJTextField.setText_1($imageColorResults.getColorRange_0().getMaxGreen_0().toString_0())
        $this.maxBlueJTextField.setText_1($imageColorResults.getColorRange_0().getMaxBlue_0().toString_0())
    }
}


