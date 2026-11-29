# Generated Code Do Not Modify
# package org.allbinary.image.gui

class ImageToolJFrame : JFrame {
    static [string] $jinterfaces = ' FileJDialogListenerInterface '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $fileJDialog = $null
    [object] $imageProcessorInput = $null
    [object] $analysisActionJDialog = $null
    [object] $analyzeJMenuItem = $null
    [object] $blueJLabel = $null
    [object] $colorRangeJLabel = $null
    [object] $createStripImageJMenuItem = $null
    [object] $fileJMenu = $null
    [object] $generateSpriteSplitterMenuItem = $null
    [object] $generateRotationMenuItem = $null
    [object] $generateMirrorSpriteMenuItem = $null
    [object] $generateRotationSpriteJMenuItem = $null
    [object] $greenJLabel = $null
    [object] $jPanel1 = $null
    [object] $mainJMenuBar = $null
    [object] $maxBlueJTextField = $null
    [object] $maxGreenJTextField = $null
    [object] $maxJLabel = $null
    [object] $maxRedJTextField = $null
    [object] $minBlueJTextField = $null
    [object] $minGreenJTextField = $null
    [object] $minJLabel = $null
    [object] $minRedJTextField = $null
    [object] $mirrorJMenuItem = $null
    [object] $okJButton = $null
    [object] $openImageJMenuItem = $null
    [object] $processingJMenu = $null
    [object] $redJLabel = $null
    [object] $scaleImagesJMenuItem = $null
    [object] $canvasImagesJMenuItem = $null
    [object] $createIconImagesJMenuItem = $null
    [object] $titleJLabel = $null
    static [object] $imageProcessorInputCompositeInterface = $null

    [void] initFields_ImageToolJFrame() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_ImageToolJFrame_0() {
        $this.jinit_JFrame_0()
        $this.initFields_ImageToolJFrame()
        $this.initComponents_0()
        $commonPhoneStrings = [CommonPhoneStrings]::getInstance_0()
        $this.setSize_2(640, 480)
        $this.getMaxRedJTextField_0().setText_1('255')
        $this.getMaxGreenJTextField_0().setText_1('255')
        $this.getMaxBlueJTextField_0().setText_1('255')
        $this.getMinRedJTextField_0().setText_1($commonPhoneStrings.ZERO)
        $this.getMinGreenJTextField_0().setText_1($commonPhoneStrings.ZERO)
        $this.getMinBlueJTextField_0().setText_1($commonPhoneStrings.ZERO)
        $this.fileJDialog = [FileJDialog]::new().jinit_FileJDialog_0()
        $this.fileJDialog.addFinishedListener_1($this)
        return $this
    }
    [void] initComponents_0() {
        $this.analysisActionJDialog = [JDialog]::new().jinit_JDialog_0()
        $this.titleJLabel = [JLabel]::new().jinit_JLabel_0()
        $this.colorRangeJLabel = [JLabel]::new().jinit_JLabel_0()
        $this.redJLabel = [JLabel]::new().jinit_JLabel_0()
        $this.minJLabel = [JLabel]::new().jinit_JLabel_0()
        $this.maxJLabel = [JLabel]::new().jinit_JLabel_0()
        $this.greenJLabel = [JLabel]::new().jinit_JLabel_0()
        $this.blueJLabel = [JLabel]::new().jinit_JLabel_0()
        $this.minRedJTextField = [JTextField]::new().jinit_JTextField_0()
        $this.maxRedJTextField = [JTextField]::new().jinit_JTextField_0()
        $this.maxGreenJTextField = [JTextField]::new().jinit_JTextField_0()
        $this.minBlueJTextField = [JTextField]::new().jinit_JTextField_0()
        $this.maxBlueJTextField = [JTextField]::new().jinit_JTextField_0()
        $this.okJButton = [JButton]::new().jinit_JButton_0()
        $this.minGreenJTextField = [JTextField]::new().jinit_JTextField_0()
        $this.jPanel1 = [JPanel]::new().jinit_JPanel_0()
        $this.mainJMenuBar = [JMenuBar]::new().jinit_JMenuBar_0()
        $this.fileJMenu = [JMenu]::new().jinit_JMenu_0()
        $this.openImageJMenuItem = [JMenuItem]::new().jinit_JMenuItem_0()
        $this.processingJMenu = [JMenu]::new().jinit_JMenu_0()
        $this.analyzeJMenuItem = [JMenuItem]::new().jinit_JMenuItem_0()
        $this.generateSpriteSplitterMenuItem = [JMenuItem]::new().jinit_JMenuItem_0()
        $this.generateRotationMenuItem = [JMenuItem]::new().jinit_JMenuItem_0()
        $this.generateMirrorSpriteMenuItem = [JMenuItem]::new().jinit_JMenuItem_0()
        $this.generateRotationSpriteJMenuItem = [JMenuItem]::new().jinit_JMenuItem_0()
        $this.createStripImageJMenuItem = [JMenuItem]::new().jinit_JMenuItem_0()
        $this.mirrorJMenuItem = [JMenuItem]::new().jinit_JMenuItem_0()
        $this.scaleImagesJMenuItem = [JMenuItem]::new().jinit_JMenuItem_0()
        $this.canvasImagesJMenuItem = [JMenuItem]::new().jinit_JMenuItem_0()
        $this.createIconImagesJMenuItem = [JMenuItem]::new().jinit_JMenuItem_0()
        $this.analysisActionJDialog.setMinimumSize_1([Dimension]::new().jinit_Dimension_2(350, 250))
        $this.titleJLabel.setText_1('              Color At Action Options            ')
        $this.colorRangeJLabel.setText_1('Color Range')
        $this.redJLabel.setText_1('Red:')
        $this.minJLabel.setText_1('Minimum')
        $this.maxJLabel.setText_1('Maximum')
        $this.greenJLabel.setText_1('Green:')
        $this.blueJLabel.setText_1('Blue:')
        $this.okJButton.setText_1('OK')
        $this.okJButton.addActionListener_1([ImageToolJFrame_ImageToolJFrame_Anon_initComponents_1]::new().jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_1_1($this))
        $analysisActionJDialogLayout = [GroupLayout]::new().jinit_GroupLayout_1($this.analysisActionJDialog.getContentPane_0())
        $this.analysisActionJDialog.getContentPane_0().setLayout_1($analysisActionJDialogLayout)
        $analysisActionJDialogLayout.setHorizontalGroup_1($analysisActionJDialogLayout.createParallelGroup_1([org]::jdesktop.layout.GroupLayout.LEADING).add_1($analysisActionJDialogLayout.createSequentialGroup_0().addContainerGap_0().add_1($analysisActionJDialogLayout.createParallelGroup_1([org]::jdesktop.layout.GroupLayout.LEADING).add_1($analysisActionJDialogLayout.createSequentialGroup_0().add_1($analysisActionJDialogLayout.createParallelGroup_1([org]::jdesktop.layout.GroupLayout.LEADING).add_1($this.blueJLabel).add_1($this.greenJLabel).add_1($this.redJLabel).add_1($this.colorRangeJLabel)).add_3(29, 29, 29).add_1($analysisActionJDialogLayout.createParallelGroup_1([org]::jdesktop.layout.GroupLayout.LEADING).add_5([org]::jdesktop.layout.GroupLayout.TRAILING, $this.minJLabel, [org]::jdesktop.layout.GroupLayout.DEFAULT_SIZE, 58, [JShort]::MAX_VALUE).add_1($analysisActionJDialogLayout.createParallelGroup_2([org]::jdesktop.layout.GroupLayout.TRAILING, $false).add_2([org]::jdesktop.layout.GroupLayout.LEADING, $this.minBlueJTextField).add_2([org]::jdesktop.layout.GroupLayout.LEADING, $this.minGreenJTextField).add_5([org]::jdesktop.layout.GroupLayout.LEADING, $this.minRedJTextField, [org]::jdesktop.layout.GroupLayout.DEFAULT_SIZE, 42, [JShort]::MAX_VALUE).add_2([org]::jdesktop.layout.GroupLayout.LEADING, $this.okJButton))).addPreferredGap_1([org]::jdesktop.layout.LayoutStyle.RELATED).add_1($analysisActionJDialogLayout.createParallelGroup_1([org]::jdesktop.layout.GroupLayout.TRAILING).add_2([org]::jdesktop.layout.GroupLayout.LEADING, $analysisActionJDialogLayout.createSequentialGroup_0().add_1($analysisActionJDialogLayout.createParallelGroup_2([org]::jdesktop.layout.GroupLayout.TRAILING, $false).add_2([org]::jdesktop.layout.GroupLayout.LEADING, $this.maxRedJTextField).add_2([org]::jdesktop.layout.GroupLayout.LEADING, $analysisActionJDialogLayout.createSequentialGroup_0().add_3(1, 1, 1).add_1($analysisActionJDialogLayout.createParallelGroup_1([org]::jdesktop.layout.GroupLayout.LEADING).add_1($this.maxBlueJTextField).add_4($this.maxGreenJTextField, [org]::jdesktop.layout.GroupLayout.PREFERRED_SIZE, 43, [org]::jdesktop.layout.GroupLayout.PREFERRED_SIZE)))).addPreferredGap_3([org]::jdesktop.layout.LayoutStyle.RELATED, 17, [JShort]::MAX_VALUE)).add_5([org]::jdesktop.layout.GroupLayout.LEADING, $this.maxJLabel, [org]::jdesktop.layout.GroupLayout.DEFAULT_SIZE, 61, [JShort]::MAX_VALUE)).addContainerGap_0()).add_2([org]::jdesktop.layout.GroupLayout.TRAILING, $analysisActionJDialogLayout.createSequentialGroup_0().add_1($this.titleJLabel).add_3(25, 25, 25)))))
        $analysisActionJDialogLayout.setVerticalGroup_1($analysisActionJDialogLayout.createParallelGroup_1([org]::jdesktop.layout.GroupLayout.LEADING).add_1($analysisActionJDialogLayout.createSequentialGroup_0().add_1($this.titleJLabel).addPreferredGap_1([org]::jdesktop.layout.LayoutStyle.RELATED).add_1($analysisActionJDialogLayout.createParallelGroup_1([org]::jdesktop.layout.GroupLayout.BASELINE).add_1($this.minJLabel).add_1($this.colorRangeJLabel).add_1($this.maxJLabel)).addPreferredGap_1([org]::jdesktop.layout.LayoutStyle.RELATED).add_1($analysisActionJDialogLayout.createParallelGroup_1([org]::jdesktop.layout.GroupLayout.TRAILING).add_1($this.redJLabel).add_1($analysisActionJDialogLayout.createParallelGroup_1([org]::jdesktop.layout.GroupLayout.BASELINE).add_4($this.minRedJTextField, [org]::jdesktop.layout.GroupLayout.PREFERRED_SIZE, [org]::jdesktop.layout.GroupLayout.DEFAULT_SIZE, [org]::jdesktop.layout.GroupLayout.PREFERRED_SIZE).add_4($this.maxRedJTextField, [org]::jdesktop.layout.GroupLayout.PREFERRED_SIZE, [org]::jdesktop.layout.GroupLayout.DEFAULT_SIZE, [org]::jdesktop.layout.GroupLayout.PREFERRED_SIZE))).addPreferredGap_1([org]::jdesktop.layout.LayoutStyle.RELATED).add_1($analysisActionJDialogLayout.createParallelGroup_1([org]::jdesktop.layout.GroupLayout.TRAILING).add_1($this.greenJLabel).add_1($analysisActionJDialogLayout.createParallelGroup_1([org]::jdesktop.layout.GroupLayout.BASELINE).add_4($this.minGreenJTextField, [org]::jdesktop.layout.GroupLayout.PREFERRED_SIZE, [org]::jdesktop.layout.GroupLayout.DEFAULT_SIZE, [org]::jdesktop.layout.GroupLayout.PREFERRED_SIZE).add_4($this.maxGreenJTextField, [org]::jdesktop.layout.GroupLayout.PREFERRED_SIZE, [org]::jdesktop.layout.GroupLayout.DEFAULT_SIZE, [org]::jdesktop.layout.GroupLayout.PREFERRED_SIZE))).addPreferredGap_1([org]::jdesktop.layout.LayoutStyle.RELATED).add_1($analysisActionJDialogLayout.createParallelGroup_1([org]::jdesktop.layout.GroupLayout.TRAILING).add_1($this.blueJLabel).add_1($analysisActionJDialogLayout.createParallelGroup_1([org]::jdesktop.layout.GroupLayout.BASELINE).add_4($this.minBlueJTextField, [org]::jdesktop.layout.GroupLayout.PREFERRED_SIZE, [org]::jdesktop.layout.GroupLayout.DEFAULT_SIZE, [org]::jdesktop.layout.GroupLayout.PREFERRED_SIZE).add_4($this.maxBlueJTextField, [org]::jdesktop.layout.GroupLayout.PREFERRED_SIZE, [org]::jdesktop.layout.GroupLayout.DEFAULT_SIZE, [org]::jdesktop.layout.GroupLayout.PREFERRED_SIZE))).add_3(16, 16, 16).add_1($this.okJButton).addContainerGap_2([org]::jdesktop.layout.GroupLayout.DEFAULT_SIZE, [JShort]::MAX_VALUE)))
        $this.setDefaultCloseOperation_1([WindowConstants]::EXIT_ON_CLOSE)
        $this.getContentPane_0().setLayout_1([GridLayout]::new().jinit_GridLayout_2(1, 0))
        $this.jPanel1.setLayout_1([GridLayout]::new().jinit_GridLayout_2(1, 0))
        $this.getContentPane_0().add_1($this.jPanel1)
        $this.fileJMenu.setText_1('File')
        $this.fileJMenu.addActionListener_1([ImageToolJFrame_ImageToolJFrame_Anon_initComponents_2]::new().jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_2_1($this))
        $this.openImageJMenuItem.setText_1('Open')
        $this.openImageJMenuItem.addActionListener_1([ImageToolJFrame_ImageToolJFrame_Anon_initComponents_3]::new().jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_3_1($this))
        $this.fileJMenu.add_1($this.openImageJMenuItem)
        $this.mainJMenuBar.add_1($this.fileJMenu)
        $this.processingJMenu.setText_1('Processing')
        $this.processingJMenu.addActionListener_1([ImageToolJFrame_ImageToolJFrame_Anon_initComponents_4]::new().jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_4_1($this))
        $this.analyzeJMenuItem.setText_1('Image Analyze')
        $this.analyzeJMenuItem.addActionListener_1([ImageToolJFrame_ImageToolJFrame_Anon_initComponents_5]::new().jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_5_1($this))
        $this.processingJMenu.add_1($this.analyzeJMenuItem)
        $this.generateMirrorSpriteMenuItem.setText_1('Mirror Sprite Generator')
        $this.generateMirrorSpriteMenuItem.addActionListener_1([ImageToolJFrame_ImageToolJFrame_Anon_initComponents_6]::new().jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_6_1($this))
        $this.processingJMenu.add_1($this.generateMirrorSpriteMenuItem)
        $this.generateRotationSpriteJMenuItem.setText_1('Rotation Sprite Generator')
        $this.generateRotationSpriteJMenuItem.addActionListener_1([ImageToolJFrame_ImageToolJFrame_Anon_initComponents_7]::new().jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_7_1($this))
        $this.processingJMenu.add_1($this.generateRotationSpriteJMenuItem)
        $this.generateSpriteSplitterMenuItem.setText_1('Sprite Splitter Generator')
        $this.generateSpriteSplitterMenuItem.addActionListener_1([ImageToolJFrame_ImageToolJFrame_Anon_initComponents_8]::new().jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_8_1($this))
        $this.processingJMenu.add_1($this.generateSpriteSplitterMenuItem)
        $this.generateRotationMenuItem.setText_1('Rotate Image Generator')
        $this.generateRotationMenuItem.addActionListener_1([ImageToolJFrame_ImageToolJFrame_Anon_initComponents_9]::new().jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_9_1($this))
        $this.processingJMenu.add_1($this.generateRotationMenuItem)
        $this.createStripImageJMenuItem.setText_1('Multi Image Unifier')
        $this.createStripImageJMenuItem.addActionListener_1([ImageToolJFrame_ImageToolJFrame_Anon_initComponents_10]::new().jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_10_1($this))
        $this.processingJMenu.add_1($this.createStripImageJMenuItem)
        $this.mirrorJMenuItem.setText_1('Mirror Image(s)')
        $this.mirrorJMenuItem.addActionListener_1([ImageToolJFrame_ImageToolJFrame_Anon_initComponents_11]::new().jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_11_1($this))
        $this.processingJMenu.add_1($this.mirrorJMenuItem)
        $this.scaleImagesJMenuItem.setText_1('Scale Image(s)')
        $this.scaleImagesJMenuItem.addActionListener_1([ImageToolJFrame_ImageToolJFrame_Anon_initComponents_12]::new().jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_12_1($this))
        $this.processingJMenu.add_1($this.scaleImagesJMenuItem)
        $this.canvasImagesJMenuItem.setText_1('Canvas Image(s)')
        $this.canvasImagesJMenuItem.addActionListener_1([ImageToolJFrame_ImageToolJFrame_Anon_initComponents_13]::new().jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_13_1($this))
        $this.processingJMenu.add_1($this.canvasImagesJMenuItem)
        $this.createIconImagesJMenuItem.setText_1('Create Icon Image(s)')
        $this.createIconImagesJMenuItem.addActionListener_1([ImageToolJFrame_ImageToolJFrame_Anon_initComponents_14]::new().jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_14_1($this))
        $this.processingJMenu.add_1($this.createIconImagesJMenuItem)
        $this.mainJMenuBar.add_1($this.processingJMenu)
        $this.setJMenuBar_1($this.mainJMenuBar)
        $this.pack_0()
    }
    [void] createStripImageJMenuItemActionPerformed_1($evt) {
        try {
            $imageUnifierJPanel = [ImageUnifierJPanel]::new().jinit_ImageUnifierJPanel_1($this.imageProcessorInput)
            $this.jPanel1.removeAll_0()
            $this.jPanel1.add_1($imageUnifierJPanel)
            $this.jPanel1.updateUI_0()
            [ImageToolJFrame]::imageProcessorInputCompositeInterface = $imageUnifierJPanel
        } catch {
            $jcaughtN79258 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN79258, [Exception])) {
                $e = $jcaughtN79258
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'createStripImageJMenuItemActionPerformed', $e)
            } else {
                throw $jcaughtN79258
            }
        }
    }
    [void] okJButtonActionPerformed_1($evt) {
        try {
            $this.logUtil.putF_3('Starting', $this, 'okJButtonActionPerformed')
            $imageAnalysisResultsArray = [ImageAnalysis]::getInstance_0().process_2($this.imageProcessorInput.getBufferedImageArray_0(), $this.getColorRangeInterface_0())
            $this.jPanel1.removeAll_0()
            $this.jPanel1.add_1([ImageAnalysisResultsJPanel]::new().jinit_ImageAnalysisResultsJPanel_1($imageAnalysisResultsArray))
            $this.jPanel1.updateUI_0()
            $this.analysisActionJDialog.setVisible_1($false)
            [ImageToolJFrame]::imageProcessorInputCompositeInterface = $null
        } catch {
            $jcaughtN79593 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN79593, [Exception])) {
                $e = $jcaughtN79593
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'okJButtonActionPerformed', $e)
            } else {
                throw $jcaughtN79593
            }
        }
    }
    [void] processingJMenuActionPerformed_1($evt) {
    }
    [void] openImageJMenuItemActionPerformed_1($evt) {
        try {
            $this.logUtil.putF_3('Starting', $this, 'openImageJMenuItemActionPerformed')
            $this.fileJDialog.setVisible_1($true)
        } catch {
            $jcaughtN80107 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN80107, [Exception])) {
                $e = $jcaughtN80107
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'openImageJMenuItemActionPerformed', $e)
            } else {
                throw $jcaughtN80107
            }
        }
    }
    [void] onFiles_1($files) {
        try {
            $this.logUtil.putF_3((('Reading ' + [JR]::str($files.Length)) + ' files.'), $this, 'onFiles')
            [Arrays]::sort_2($files, [ImageToolJFrame_ImageToolJFrame_Anon_onFiles_1]::new().jinit_ImageToolJFrame_ImageToolJFrame_Anon_onFiles_1_0())
            $bufferedImageArray = [object[]]::new($files.Length)
            $index = 0
            for (; ($index -lt $files.Length); $index++) {
                $bufferedImageArray[$index] = [ImageIO]::read_1($files[$index])
                if (([JR]::isNull($bufferedImageArray[$index]))) {
                    throw [JR]::throwable([Exception]::new().jinit_Exception_1(('Unable to read file: ' + [JR]::str($files[$index].getPath_0()))))
                }
            }
            $this.imageProcessorInput = [ImageProcessorInput]::new().jinit_ImageProcessorInput_2($files, $bufferedImageArray)
            $this.fileJDialog.setVisible_1($false)
            if ((-not [JR]::isNull([ImageToolJFrame]::imageProcessorInputCompositeInterface))) {
                [ImageToolJFrame]::imageProcessorInputCompositeInterface.setImageProcessorInput_1($this.imageProcessorInput)
            }
        } catch {
            $jcaughtN80343 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN80343, [Exception])) {
                $e = $jcaughtN80343
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'onFiles', $e)
            } else {
                throw $jcaughtN80343
            }
        }
    }
    [void] fileJMenuActionPerformed_1($evt) {
    }
    [void] analyzeJMenuItemActionPerformed_1($evt) {
        try {
            $this.logUtil.putF_3('Starting', $this, 'analyzeJMenuItemActionPerformed')
            $this.analysisActionJDialog.setVisible_1($true)
        } catch {
            $jcaughtN81141 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN81141, [Exception])) {
                $e = $jcaughtN81141
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'analyzeJMenuItemActionPerformed', $e)
            } else {
                throw $jcaughtN81141
            }
        }
    }
    [void] generateRotationSpriteJMenuItemActionPerformed_1($evt) {
        try {
            $this.logUtil.putF_3('Starting', $this, 'generateRotationSpriteJMenuItemActionPerformed')
            $spriteImageJPanel = [RotationSpriteImageJPanel]::new().jinit_RotationSpriteImageJPanel_1($this.imageProcessorInput)
            $this.jPanel1.removeAll_0()
            $this.jPanel1.add_1($spriteImageJPanel)
            $this.jPanel1.updateUI_0()
            [ImageToolJFrame]::imageProcessorInputCompositeInterface = $spriteImageJPanel
        } catch {
            $jcaughtN81377 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN81377, [Exception])) {
                $e = $jcaughtN81377
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'generateRotationSpriteJMenuItemActionPerformed', $e)
            } else {
                throw $jcaughtN81377
            }
        }
    }
    [void] generateSpriteSplitterMenuItemActionPerformed_1($evt) {
        try {
            $this.logUtil.putF_3('Starting', $this, 'generateRotationSpriteJMenuItemActionPerformed')
            $imageJPanel = [SpriteSplitterImageJPanel]::new().jinit_SpriteSplitterImageJPanel_1($this.imageProcessorInput)
            $this.jPanel1.removeAll_0()
            $this.jPanel1.add_1($imageJPanel)
            $this.jPanel1.updateUI_0()
            [ImageToolJFrame]::imageProcessorInputCompositeInterface = $imageJPanel
        } catch {
            $jcaughtN81749 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN81749, [Exception])) {
                $e = $jcaughtN81749
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'generateRotationMenuItemActionPerformed', $e)
            } else {
                throw $jcaughtN81749
            }
        }
    }
    [void] generateRotationMenuItemActionPerformed_1($evt) {
        try {
            $this.logUtil.putF_3('Starting', $this, 'generateRotationSpriteJMenuItemActionPerformed')
            $rotationImageJPanel = [RotationImageJPanel]::new().jinit_RotationImageJPanel_1($this.imageProcessorInput)
            $this.jPanel1.removeAll_0()
            $this.jPanel1.add_1($rotationImageJPanel)
            $this.jPanel1.updateUI_0()
            [ImageToolJFrame]::imageProcessorInputCompositeInterface = $rotationImageJPanel
        } catch {
            $jcaughtN82121 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN82121, [Exception])) {
                $e = $jcaughtN82121
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'generateRotationMenuItemActionPerformed', $e)
            } else {
                throw $jcaughtN82121
            }
        }
    }
    [void] scaleImagesJMenuItemActionPerformed_1($evt) {
        try {
            $this.logUtil.putF_3($this.commonStrings.START, $this, 'scaleImagesJMenuItemActionPerformed')
            $resizeImageJPanel = [ResizeImageJPanel]::new().jinit_ResizeImageJPanel_1($this.imageProcessorInput)
            $this.jPanel1.removeAll_0()
            $this.jPanel1.add_1($resizeImageJPanel)
            $this.jPanel1.updateUI_0()
            [ImageToolJFrame]::imageProcessorInputCompositeInterface = $resizeImageJPanel
        } catch {
            $jcaughtN82493 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN82493, [Exception])) {
                $e = $jcaughtN82493
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'scaleImagesJMenuItemActionPerformed', $e)
            } else {
                throw $jcaughtN82493
            }
        }
    }
    [void] createIconsJMenuItemActionPerformed_1($evt) {
        try {
            $this.logUtil.putF_3($this.commonStrings.START, $this, 'createIconsJMenuItemActionPerformed')
            $createIconImagesJPanel = [CreateIconImagesJPanel]::new().jinit_CreateIconImagesJPanel_1($this.imageProcessorInput)
            $this.jPanel1.removeAll_0()
            $this.jPanel1.add_1($createIconImagesJPanel)
            $this.jPanel1.updateUI_0()
            [ImageToolJFrame]::imageProcessorInputCompositeInterface = $createIconImagesJPanel
        } catch {
            $jcaughtN82873 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN82873, [Exception])) {
                $e = $jcaughtN82873
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'scaleImagesJMenuItemActionPerformed', $e)
            } else {
                throw $jcaughtN82873
            }
        }
    }
    [void] canvasImagesJMenuItemActionPerformed_1($evt) {
        try {
            $this.logUtil.putF_3($this.commonStrings.START, $this, 'canvasImagesJMenuItemActionPerformed')
            $resizeImageJPanel = [CanvasImageJPanel]::new().jinit_CanvasImageJPanel_1($this.imageProcessorInput)
            $this.jPanel1.removeAll_0()
            $this.jPanel1.add_1($resizeImageJPanel)
            $this.jPanel1.updateUI_0()
            [ImageToolJFrame]::imageProcessorInputCompositeInterface = $resizeImageJPanel
        } catch {
            $jcaughtN83253 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN83253, [Exception])) {
                $e = $jcaughtN83253
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'scaleImagesJMenuItemActionPerformed', $e)
            } else {
                throw $jcaughtN83253
            }
        }
    }
    [void] generateMirrorSpriteMenuItemActionPerformed_1($evt) {
        try {
            $this.logUtil.putF_3('Starting', $this, 'generateMirrorSpriteJMenuItemActionPerformed')
            $spriteImageJPanel = [MirrorSpriteImageJPanel]::new().jinit_MirrorSpriteImageJPanel_1($this.imageProcessorInput)
            $this.jPanel1.removeAll_0()
            $this.jPanel1.add_1($spriteImageJPanel)
            $this.jPanel1.updateUI_0()
            [ImageToolJFrame]::imageProcessorInputCompositeInterface = $spriteImageJPanel
        } catch {
            $jcaughtN83633 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN83633, [Exception])) {
                $e = $jcaughtN83633
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'generateMirrorSpriteJMenuItemActionPerformed', $e)
            } else {
                throw $jcaughtN83633
            }
        }
    }
    [void] mirrorJMenuItemActionPerformed_1($evt) {
        try {
            $this.logUtil.putF_3('Starting', $this, 'generateMirrorJMenuItemActionPerformed')
            $mirrorImageJPanel = [MirrorImageJPanel]::new().jinit_MirrorImageJPanel_1($this.imageProcessorInput)
            $this.jPanel1.removeAll_0()
            $this.jPanel1.add_1($mirrorImageJPanel)
            $this.jPanel1.updateUI_0()
            [ImageToolJFrame]::imageProcessorInputCompositeInterface = $mirrorImageJPanel
        } catch {
            $jcaughtN83987 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN83987, [Exception])) {
                $e = $jcaughtN83987
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'generateMirrorJMenuItemActionPerformed', $e)
            } else {
                throw $jcaughtN83987
            }
        }
    }
    [object] getColorRangeInterface_0() {
        $colorRangeInterface = [ColorRange]::new().jinit_ColorRange_0()
        $colorRangeInterface.setMinRed_1($this.getMinRedJTextField_0().getText_0().intValue_0())
        $colorRangeInterface.setMaxRed_1($this.getMaxRedJTextField_0().getText_0().intValue_0())
        $colorRangeInterface.setMinGreen_1($this.getMinGreenJTextField_0().getText_0().intValue_0())
        $colorRangeInterface.setMaxGreen_1($this.getMaxGreenJTextField_0().getText_0().intValue_0())
        $colorRangeInterface.setMinBlue_1($this.getMinBlueJTextField_0().getText_0().intValue_0())
        $colorRangeInterface.setMaxBlue_1($this.getMaxBlueJTextField_0().getText_0().intValue_0())
        return $colorRangeInterface
        return $null
    }
    [object] getMaxBlueJTextField_0() {
        return $this.maxBlueJTextField
        return $null
    }
    [void] setMaxBlueJTextField_1($maxBlueJTextField_l) {
        $this.maxBlueJTextField = $this.maxBlueJTextField
    }
    [object] getMaxGreenJTextField_0() {
        return $this.maxGreenJTextField
        return $null
    }
    [void] setMaxGreenJTextField_1($maxGreenJTextField_l) {
        $this.maxGreenJTextField = $this.maxGreenJTextField
    }
    [object] getMaxRedJTextField_0() {
        return $this.maxRedJTextField
        return $null
    }
    [void] setMaxRedJTextField_1($maxRedJTextField_l) {
        $this.maxRedJTextField = $this.maxRedJTextField
    }
    [object] getMinBlueJTextField_0() {
        return $this.minBlueJTextField
        return $null
    }
    [void] setMinBlueJTextField_1($minBlueJTextField_l) {
        $this.minBlueJTextField = $this.minBlueJTextField
    }
    [object] getMinGreenJTextField_0() {
        return $this.minGreenJTextField
        return $null
    }
    [void] setMinGreenJTextField_1($minGreenJTextField_l) {
        $this.minGreenJTextField = $this.minGreenJTextField
    }
    [object] getMinRedJTextField_0() {
        return $this.minRedJTextField
        return $null
    }
    [void] setMinRedJTextField_1($minRedJTextField_l) {
        $this.minRedJTextField = $this.minRedJTextField
    }
}

class ImageToolJFrame_ImageToolJFrame_Anon_initComponents_1 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_1() {
    }
        [object] jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_1_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_1()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.okJButtonActionPerformed_1($evt)
        }
}

class ImageToolJFrame_ImageToolJFrame_Anon_initComponents_2 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_2() {
    }
        [object] jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_2_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_2()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.fileJMenuActionPerformed_1($evt)
        }
}

class ImageToolJFrame_ImageToolJFrame_Anon_initComponents_3 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_3() {
    }
        [object] jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_3_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_3()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.openImageJMenuItemActionPerformed_1($evt)
        }
}

class ImageToolJFrame_ImageToolJFrame_Anon_initComponents_4 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_4() {
    }
        [object] jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_4_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_4()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.processingJMenuActionPerformed_1($evt)
        }
}

class ImageToolJFrame_ImageToolJFrame_Anon_initComponents_5 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_5() {
    }
        [object] jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_5_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_5()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.analyzeJMenuItemActionPerformed_1($evt)
        }
}

class ImageToolJFrame_ImageToolJFrame_Anon_initComponents_6 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_6() {
    }
        [object] jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_6_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_6()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.generateMirrorSpriteMenuItemActionPerformed_1($evt)
        }
}

class ImageToolJFrame_ImageToolJFrame_Anon_initComponents_7 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_7() {
    }
        [object] jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_7_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_7()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.generateRotationSpriteJMenuItemActionPerformed_1($evt)
        }
}

class ImageToolJFrame_ImageToolJFrame_Anon_initComponents_8 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_8() {
    }
        [object] jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_8_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_8()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.generateSpriteSplitterMenuItemActionPerformed_1($evt)
        }
}

class ImageToolJFrame_ImageToolJFrame_Anon_initComponents_9 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_9() {
    }
        [object] jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_9_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_9()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.generateRotationMenuItemActionPerformed_1($evt)
        }
}

class ImageToolJFrame_ImageToolJFrame_Anon_initComponents_10 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_10() {
    }
        [object] jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_10_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_10()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.createStripImageJMenuItemActionPerformed_1($evt)
        }
}

class ImageToolJFrame_ImageToolJFrame_Anon_initComponents_11 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_11() {
    }
        [object] jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_11_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_11()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.mirrorJMenuItemActionPerformed_1($evt)
        }
}

class ImageToolJFrame_ImageToolJFrame_Anon_initComponents_12 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_12() {
    }
        [object] jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_12_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_12()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.scaleImagesJMenuItemActionPerformed_1($evt)
        }
}

class ImageToolJFrame_ImageToolJFrame_Anon_initComponents_13 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_13() {
    }
        [object] jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_13_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_13()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.canvasImagesJMenuItemActionPerformed_1($evt)
        }
}

class ImageToolJFrame_ImageToolJFrame_Anon_initComponents_14 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_14() {
    }
        [object] jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_14_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_14()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.createIconsJMenuItemActionPerformed_1($evt)
        }
}

class ImageToolJFrame_ImageToolJFrame_Anon_onFiles_1 : JObject {
    static [string] $jinterfaces = ' Comparator '

    [void] initFields_ImageToolJFrame_ImageToolJFrame_Anon_onFiles_1() {
    }
        [object] jinit_ImageToolJFrame_ImageToolJFrame_Anon_onFiles_1_0() {
            $this.jinit_JObject_0()
            $this.initFields_ImageToolJFrame_ImageToolJFrame_Anon_onFiles_1()
            return $this
        }
        [object] compare_2($file1, $file2) {
            $fileNameIndexValue1 = $this.extractIndexNumberIfAnyFromFileName_1($file1.getName_0())
            $fileNameIndexValue2 = $this.extractIndexNumberIfAnyFromFileName_1($file2.getName_0())
            return [JR]::i32($fileNameIndexValue1 - $fileNameIndexValue2)
            return $null
        }
        [object] extractIndexNumberIfAnyFromFileName_1($name) {
            $i = 0
            try {
                $start = [JR]::i32($name.lastIndexOf_1(95) + 1)
                $end = $name.lastIndexOf_1(46)
                $number = $name.substring_2($start, $end)
                $i = [JInteger]::parseInt_1($number)
            } catch {
                $jcaughtN89257 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN89257, [Exception])) {
                    $e = $jcaughtN89257
                $i = 0
                } else {
                    throw $jcaughtN89257
                }
            }
            return $i
            return $null
        }
}


