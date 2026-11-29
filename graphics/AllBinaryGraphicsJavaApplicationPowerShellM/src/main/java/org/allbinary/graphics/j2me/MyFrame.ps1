# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me

class MyFrame : JFrame {
    static [string] $jinterfaces = ' FileJDialogListenerInterface HashMapJDialogListenerInterface KeyListener '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $guiLog = $null
    [object] $xslHelper = $null
    [object] $JAVA_TEMPLATE = $null
    [object] $SAVEEXTENSION = $null
    [object] $JAVAEXTENSION = $null
    [object] $fileJDialog = $null
    [object] $rotateJDialog = $null
    [object] $animateJButton = $null
    [object] $autoDamageJMenuItem = $null
    [object] $autoExplodeJMenuItem = $null
    [object] $autoGrowJMenuItem = $null
    [object] $autoRotateGenerationJMenuItem = $null
    [object] $autoSheildMenuItem = $null
    [object] $autoShrinkJMenuItem = $null
    [object] $centerJMenuItem = $null
    [object] $copyJMenuItem1 = $null
    [object] $exitJMenuItem = $null
    [object] $explodeAllJMenuItem = $null
    [object] $exportJMenuItem1 = $null
    [object] $fileJMenu = $null
    [object] $frameJMenu = $null
    [object] $generateJMenu = $null
    [object] $insertAfterJMenuItem = $null
    [object] $insertBeforeJMenuItem = $null
    [object] $jButton1 = $null
    [object] $jButton2 = $null
    [object] $jButton3 = $null
    [object] $jButton4 = $null
    [object] $jButton41 = $null
    [object] $jButton5 = $null
    [object] $jMenu1 = $null
    [object] $jMenuItem1 = $null
    [object] $jPanel1 = $null
    [object] $jTabbedPane = $null
    [object] $jToolBar1 = $null
    [object] $mainJPanel = $null
    [object] $menuJMenuBar = $null
    [object] $newJMenuItem = $null
    [object] $nextFrameJMenuItem = $null
    [object] $objectJMenu = $null
    [object] $openJButton = $null
    [object] $openJMenuItem = $null
    [object] $playJButton = $null
    [object] $previousFrameJMenuItem = $null
    [object] $removeJMenuItem = $null
    [object] $saveAsJMenuItem = $null
    [object] $saveJButton = $null
    [object] $saveJMenuItem = $null
    [object] $statusJPanel = $null
    [object] $stopJjButton = $null
    [object] $viewJMenu = $null
    [object] $zoomInJMenuItem = $null
    [object] $zoomOutJMenuItem = $null
    static [object] $MAXWORKAREAS = 10
    static [object] $numberOfWorkAreas = 0
    static [object] $PATH = 'G:/mnt/bc/mydev/work/graphics/AllBinaryGraphicsJavaApplication'
    static [object] $SAVE_PATH = $null
    static [object] $TEMPLATE_EXPORT_PATH = $null
    static [object] $statusJLabel = $null

    static MyFrame() {
        [MyFrame]::SAVE_PATH = ([MyFrame]::PATH + '/save')
        [MyFrame]::TEMPLATE_EXPORT_PATH = ([MyFrame]::PATH + '/templates/export')
    }

    [void] initFields_MyFrame() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.guiLog = [GuiLog]::getInstance_0()
        $this.xslHelper = [XslHelper]::getInstance_0()
        $this.JAVA_TEMPLATE = 'svgExport.xsl'
        $this.SAVEEXTENSION = '.gxml'
        $this.JAVAEXTENSION = '.javax'
    }
    [object] jinit_MyFrame_0() {
        $this.jinit_JFrame_0()
        $this.initFields_MyFrame()
        $this.initComponents_0()
        $this.setSize_1([Dimension]::new().jinit_Dimension_2(550, 400))
        $this.mainJPanel.setSize_1([Dimension]::new().jinit_Dimension_2(550, 400))
        $this.jTabbedPane.setSize_1([Dimension]::new().jinit_Dimension_2(550, 400))
        $this.fileJDialog = [FileJDialog]::new().jinit_FileJDialog_0()
        $this.fileJDialog.addFinishedListener_1($this)
        $this.rotateJDialog = [RotateJDialog]::new().jinit_RotateJDialog_2($this, $false)
        return $this
    }
    [void] initComponents_0() {
        $this.jToolBar1 = [JToolBar]::new().jinit_JToolBar_0()
        $this.jButton2 = [JButton]::new().jinit_JButton_0()
        $this.saveJButton = [JButton]::new().jinit_JButton_0()
        $this.jButton1 = [JButton]::new().jinit_JButton_0()
        $this.openJButton = [JButton]::new().jinit_JButton_0()
        $this.jButton3 = [JButton]::new().jinit_JButton_0()
        $this.jButton4 = [JButton]::new().jinit_JButton_0()
        $this.jButton41 = [JButton]::new().jinit_JButton_0()
        $this.jButton5 = [JButton]::new().jinit_JButton_0()
        $this.animateJButton = [JButton]::new().jinit_JButton_0()
        $this.playJButton = [JButton]::new().jinit_JButton_0()
        $this.stopJjButton = [JButton]::new().jinit_JButton_0()
        $this.jPanel1 = [JPanel]::new().jinit_JPanel_0()
        $this.mainJPanel = [JPanel]::new().jinit_JPanel_0()
        $this.jTabbedPane = [JTabbedPane]::new().jinit_JTabbedPane_0()
        $this.statusJPanel = [JPanel]::new().jinit_JPanel_0()
        [MyFrame]::statusJLabel = [JLabel]::new().jinit_JLabel_0()
        $this.menuJMenuBar = [JMenuBar]::new().jinit_JMenuBar_0()
        $this.fileJMenu = [JMenu]::new().jinit_JMenu_0()
        $this.newJMenuItem = [JMenuItem]::new().jinit_JMenuItem_0()
        $this.openJMenuItem = [JMenuItem]::new().jinit_JMenuItem_0()
        $this.saveJMenuItem = [JMenuItem]::new().jinit_JMenuItem_0()
        $this.saveAsJMenuItem = [JMenuItem]::new().jinit_JMenuItem_0()
        $this.exportJMenuItem1 = [JMenuItem]::new().jinit_JMenuItem_0()
        $this.exitJMenuItem = [JMenuItem]::new().jinit_JMenuItem_0()
        $this.viewJMenu = [JMenu]::new().jinit_JMenu_0()
        $this.zoomInJMenuItem = [JMenuItem]::new().jinit_JMenuItem_0()
        $this.zoomOutJMenuItem = [JMenuItem]::new().jinit_JMenuItem_0()
        $this.objectJMenu = [JMenu]::new().jinit_JMenu_0()
        $this.explodeAllJMenuItem = [JMenuItem]::new().jinit_JMenuItem_0()
        $this.frameJMenu = [JMenu]::new().jinit_JMenu_0()
        $this.previousFrameJMenuItem = [JMenuItem]::new().jinit_JMenuItem_0()
        $this.nextFrameJMenuItem = [JMenuItem]::new().jinit_JMenuItem_0()
        $this.removeJMenuItem = [JMenuItem]::new().jinit_JMenuItem_0()
        $this.copyJMenuItem1 = [JMenuItem]::new().jinit_JMenuItem_0()
        $this.insertAfterJMenuItem = [JMenuItem]::new().jinit_JMenuItem_0()
        $this.insertBeforeJMenuItem = [JMenuItem]::new().jinit_JMenuItem_0()
        $this.generateJMenu = [JMenu]::new().jinit_JMenu_0()
        $this.centerJMenuItem = [JMenuItem]::new().jinit_JMenuItem_0()
        $this.autoDamageJMenuItem = [JMenuItem]::new().jinit_JMenuItem_0()
        $this.autoExplodeJMenuItem = [JMenuItem]::new().jinit_JMenuItem_0()
        $this.autoGrowJMenuItem = [JMenuItem]::new().jinit_JMenuItem_0()
        $this.jMenuItem1 = [JMenuItem]::new().jinit_JMenuItem_0()
        $this.autoRotateGenerationJMenuItem = [JMenuItem]::new().jinit_JMenuItem_0()
        $this.autoSheildMenuItem = [JMenuItem]::new().jinit_JMenuItem_0()
        $this.autoShrinkJMenuItem = [JMenuItem]::new().jinit_JMenuItem_0()
        $this.jMenu1 = [JMenu]::new().jinit_JMenu_0()
        $this.addWindowListener_1([MyFrame_MyFrame_Anon_initComponents_1]::new().jinit_MyFrame_MyFrame_Anon_initComponents_1_1($this))
        $this.jButton2.setText_1('New')
        $this.jButton2.addActionListener_1([MyFrame_MyFrame_Anon_initComponents_2]::new().jinit_MyFrame_MyFrame_Anon_initComponents_2_1($this))
        $this.jToolBar1.add_1($this.jButton2)
        $this.saveJButton.setText_1('Save')
        $this.saveJButton.addActionListener_1([MyFrame_MyFrame_Anon_initComponents_3]::new().jinit_MyFrame_MyFrame_Anon_initComponents_3_1($this))
        $this.jToolBar1.add_1($this.saveJButton)
        $this.jButton1.setText_1('Export')
        $this.jButton1.addActionListener_1([MyFrame_MyFrame_Anon_initComponents_4]::new().jinit_MyFrame_MyFrame_Anon_initComponents_4_1($this))
        $this.jToolBar1.add_1($this.jButton1)
        $this.openJButton.setText_1('Open')
        $this.openJButton.addActionListener_1([MyFrame_MyFrame_Anon_initComponents_5]::new().jinit_MyFrame_MyFrame_Anon_initComponents_5_1($this))
        $this.jToolBar1.add_1($this.openJButton)
        $this.jButton3.setText_1('Copy')
        $this.jToolBar1.add_1($this.jButton3)
        $this.jButton4.setText_1('Insert Before')
        $this.jToolBar1.add_1($this.jButton4)
        $this.jButton41.setText_1('Insert After')
        $this.jToolBar1.add_1($this.jButton41)
        $this.jButton5.setText_1('Delete')
        $this.jToolBar1.add_1($this.jButton5)
        $this.animateJButton.setText_1('AnimateEdit')
        $this.jToolBar1.add_1($this.animateJButton)
        $this.playJButton.setText_1('Play')
        $this.playJButton.addMouseListener_1([MyFrame_MyFrame_Anon_initComponents_6]::new().jinit_MyFrame_MyFrame_Anon_initComponents_6_1($this))
        $this.jToolBar1.add_1($this.playJButton)
        $this.stopJjButton.setText_1('Stop')
        $this.stopJjButton.addMouseListener_1([MyFrame_MyFrame_Anon_initComponents_7]::new().jinit_MyFrame_MyFrame_Anon_initComponents_7_1($this))
        $this.jToolBar1.add_1($this.stopJjButton)
        $this.getContentPane_0().add_2($this.jToolBar1, [BorderLayout]::NORTH)
        $this.jPanel1.setLayout_1([GridLayout]::new().jinit_GridLayout_2(1, 0))
        $this.mainJPanel.setLayout_1([GridLayout]::new().jinit_GridLayout_2(1, 0))
        $this.jTabbedPane.setMinimumSize_1([Dimension]::new().jinit_Dimension_2(550, 400))
        $this.jTabbedPane.addChangeListener_1([MyFrame_MyFrame_Anon_initComponents_8]::new().jinit_MyFrame_MyFrame_Anon_initComponents_8_1($this))
        $this.mainJPanel.add_1($this.jTabbedPane)
        $this.jPanel1.add_1($this.mainJPanel)
        $this.getContentPane_0().add_2($this.jPanel1, [BorderLayout]::CENTER)
        $this.statusJPanel.setLayout_1([GridLayout]::new().jinit_GridLayout_2(1, 0))
        [MyFrame]::statusJLabel.setText_1('Status Bar')
        $this.statusJPanel.add_1([MyFrame]::statusJLabel)
        $this.getContentPane_0().add_2($this.statusJPanel, [BorderLayout]::SOUTH)
        $this.fileJMenu.setText_1('File')
        $this.fileJMenu.addActionListener_1([MyFrame_MyFrame_Anon_initComponents_9]::new().jinit_MyFrame_MyFrame_Anon_initComponents_9_1($this))
        $this.newJMenuItem.setText_1('New')
        $this.newJMenuItem.addActionListener_1([MyFrame_MyFrame_Anon_initComponents_10]::new().jinit_MyFrame_MyFrame_Anon_initComponents_10_1($this))
        $this.fileJMenu.add_1($this.newJMenuItem)
        $this.openJMenuItem.setText_1('Open')
        $this.openJMenuItem.addActionListener_1([MyFrame_MyFrame_Anon_initComponents_11]::new().jinit_MyFrame_MyFrame_Anon_initComponents_11_1($this))
        $this.fileJMenu.add_1($this.openJMenuItem)
        $this.saveJMenuItem.setText_1('Save')
        $this.saveJMenuItem.addMouseListener_1([MyFrame_MyFrame_Anon_initComponents_12]::new().jinit_MyFrame_MyFrame_Anon_initComponents_12_1($this))
        $this.fileJMenu.add_1($this.saveJMenuItem)
        $this.saveAsJMenuItem.setText_1('SaveAs')
        $this.fileJMenu.add_1($this.saveAsJMenuItem)
        $this.exportJMenuItem1.setText_1('Export')
        $this.exportJMenuItem1.addActionListener_1([MyFrame_MyFrame_Anon_initComponents_13]::new().jinit_MyFrame_MyFrame_Anon_initComponents_13_1($this))
        $this.fileJMenu.add_1($this.exportJMenuItem1)
        $this.exitJMenuItem.setText_1('Exit')
        $this.exitJMenuItem.addActionListener_1([MyFrame_MyFrame_Anon_initComponents_14]::new().jinit_MyFrame_MyFrame_Anon_initComponents_14_1($this))
        $this.fileJMenu.add_1($this.exitJMenuItem)
        $this.menuJMenuBar.add_1($this.fileJMenu)
        $this.viewJMenu.setText_1('View')
        $this.zoomInJMenuItem.setText_1('Zoom In')
        $this.zoomInJMenuItem.addMouseListener_1([MyFrame_MyFrame_Anon_initComponents_15]::new().jinit_MyFrame_MyFrame_Anon_initComponents_15_1($this))
        $this.viewJMenu.add_1($this.zoomInJMenuItem)
        $this.zoomOutJMenuItem.setText_1('Zoom Out')
        $this.zoomOutJMenuItem.addMouseListener_1([MyFrame_MyFrame_Anon_initComponents_16]::new().jinit_MyFrame_MyFrame_Anon_initComponents_16_1($this))
        $this.viewJMenu.add_1($this.zoomOutJMenuItem)
        $this.menuJMenuBar.add_1($this.viewJMenu)
        $this.objectJMenu.setText_1('Objects')
        $this.explodeAllJMenuItem.setText_1('Explode All')
        $this.explodeAllJMenuItem.addMouseListener_1([MyFrame_MyFrame_Anon_initComponents_17]::new().jinit_MyFrame_MyFrame_Anon_initComponents_17_1($this))
        $this.objectJMenu.add_1($this.explodeAllJMenuItem)
        $this.menuJMenuBar.add_1($this.objectJMenu)
        $this.frameJMenu.setText_1('Frame')
        $this.frameJMenu.addActionListener_1([MyFrame_MyFrame_Anon_initComponents_18]::new().jinit_MyFrame_MyFrame_Anon_initComponents_18_1($this))
        $this.previousFrameJMenuItem.setText_1('Previous')
        $this.frameJMenu.add_1($this.previousFrameJMenuItem)
        $this.nextFrameJMenuItem.setText_1([CommonLabels]::getInstance_0().NEXT)
        $this.frameJMenu.add_1($this.nextFrameJMenuItem)
        $this.removeJMenuItem.setText_1('Remove')
        $this.frameJMenu.add_1($this.removeJMenuItem)
        $this.copyJMenuItem1.setText_1('Copy')
        $this.frameJMenu.add_1($this.copyJMenuItem1)
        $this.insertAfterJMenuItem.setText_1('Ins After')
        $this.frameJMenu.add_1($this.insertAfterJMenuItem)
        $this.insertBeforeJMenuItem.setText_1('Ins Before')
        $this.frameJMenu.add_1($this.insertBeforeJMenuItem)
        $this.menuJMenuBar.add_1($this.frameJMenu)
        $this.generateJMenu.setText_1('Generate')
        $this.centerJMenuItem.setText_1('Center')
        $this.centerJMenuItem.addActionListener_1([MyFrame_MyFrame_Anon_initComponents_19]::new().jinit_MyFrame_MyFrame_Anon_initComponents_19_1($this))
        $this.generateJMenu.add_1($this.centerJMenuItem)
        $this.autoDamageJMenuItem.setText_1('Damage')
        $this.generateJMenu.add_1($this.autoDamageJMenuItem)
        $this.autoExplodeJMenuItem.setText_1('Explode')
        $this.autoExplodeJMenuItem.addMouseListener_1([MyFrame_MyFrame_Anon_initComponents_20]::new().jinit_MyFrame_MyFrame_Anon_initComponents_20_1($this))
        $this.generateJMenu.add_1($this.autoExplodeJMenuItem)
        $this.autoGrowJMenuItem.setText_1('Grow')
        $this.generateJMenu.add_1($this.autoGrowJMenuItem)
        $this.jMenuItem1.setText_1('Mirror')
        $this.jMenuItem1.addActionListener_1([MyFrame_MyFrame_Anon_initComponents_21]::new().jinit_MyFrame_MyFrame_Anon_initComponents_21_1($this))
        $this.generateJMenu.add_1($this.jMenuItem1)
        $this.autoRotateGenerationJMenuItem.setText_1('Rotate')
        $this.autoRotateGenerationJMenuItem.addMouseListener_1([MyFrame_MyFrame_Anon_initComponents_22]::new().jinit_MyFrame_MyFrame_Anon_initComponents_22_1($this))
        $this.generateJMenu.add_1($this.autoRotateGenerationJMenuItem)
        $this.autoSheildMenuItem.setText_1('Shield')
        $this.generateJMenu.add_1($this.autoSheildMenuItem)
        $this.autoShrinkJMenuItem.setText_1('Shrink')
        $this.generateJMenu.add_1($this.autoShrinkJMenuItem)
        $this.menuJMenuBar.add_1($this.generateJMenu)
        $this.jMenu1.setText_1('Help')
        $this.menuJMenuBar.add_1($this.jMenu1)
        $this.setJMenuBar_1($this.menuJMenuBar)
        $this.pack_0()
    }
    [void] explodeAllJMenuItemMousePressed_1($evt) {
        try {
            [MyCanvasEventService]::fire_1([MyCanvasEvent]::new().jinit_MyCanvasEvent_1([MyCanvasEventSource]::new().jinit_MyCanvasEventSource_2([MyCanvasEventService]::EXPLODE, $null)))
        } catch {
            $jcaughtN88288 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN88288, [Exception])) {
                $e = $jcaughtN88288
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'explodeAllJMenuItemMousePressed', $e)
            } else {
                throw $jcaughtN88288
            }
        }
    }
    [void] autoExplodeJMenuItemMousePressed_1($evt) {
        try {
            [MyCanvasEventService]::fire_1([MyCanvasEvent]::new().jinit_MyCanvasEvent_1([MyCanvasEventSource]::new().jinit_MyCanvasEventSource_2([MyCanvasEventService]::AUTOEXPLODE, $null)))
        } catch {
            $jcaughtN88541 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN88541, [Exception])) {
                $e = $jcaughtN88541
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'autoExplodeJMenuItemMousePressed', $e)
            } else {
                throw $jcaughtN88541
            }
        }
    }
    [void] stopJjButtonMousePressed_1($evt) {
        $this.getSelectedWorkArea_0().stop_0()
    }
    [void] playJButtonMousePressed_1($evt) {
        $this.getSelectedWorkArea_0().play_0()
    }
    [void] autoRotateGenerationJMenuItemMousePressed_1($evt) {
        $this.rotateJDialog.setVisible_1($true)
    }
    [void] zoomOutJMenuItemMousePressed_1($evt) {
        $this.getSelectedWorkArea_0().changeZoom_1([JR]::i32(-1))
    }
    [void] zoomInJMenuItemMousePressed_1($evt) {
        $this.getSelectedWorkArea_0().changeZoom_1(1)
    }
    [void] openJMenuItemActionPerformed_1($evt) {
        $this.openGraphics_0()
    }
    [void] exportJMenuItem1ActionPerformed_1($evt) {
        $this.export_0()
    }
    [void] saveJMenuItemMousePressed_1($evt) {
        $this.save_0()
    }
    [void] jTabbedPaneStateChanged_1($evt) {
        $this.updateSelectedWorkArea_0()
    }
    [void] frameJMenuActionPerformed_1($evt) {
    }
    [void] exitJMenuItemActionPerformed_1($evt) {
        [JSystem]::exit_1(0)
    }
    [void] newJMenuItemActionPerformed_1($evt) {
        $this.newGraphics_0()
    }
    [void] fileJMenuActionPerformed_1($evt) {
    }
    [void] exitForm_1($evt) {
        [JSystem]::exit_1(0)
    }
    [void] openJButtonActionPerformed_1($evt) {
        $this.openGraphics_0()
    }
    [void] jButton2ActionPerformed_1($evt) {
        $this.newGraphics_0()
    }
    [void] centerJMenuItemActionPerformed_1($evt) {
        try {
            [MyCanvasEventService]::fire_1([MyCanvasEvent]::new().jinit_MyCanvasEvent_1([MyCanvasEventSource]::new().jinit_MyCanvasEventSource_2([MyCanvasEventService]::CENTER, $null)))
        } catch {
            $jcaughtN90108 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN90108, [Exception])) {
                $e = $jcaughtN90108
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'centerJMenuItemActionPerformed', $e)
            } else {
                throw $jcaughtN90108
            }
        }
    }
    [void] saveJButtonActionPerformed_1($evt) {
        $this.save_0()
    }
    [void] jButton1ActionPerformed_1($evt) {
        $this.export_0()
    }
    [void] jMenuItem1ActionPerformed_1($evt) {
        try {
            $this.getSelectedWorkArea_0().autoMirror_0()
        } catch {
            $jcaughtN90483 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN90483, [Exception])) {
                $e = $jcaughtN90483
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'centerJMenuItemActionPerformed', $e)
            } else {
                throw $jcaughtN90483
            }
        }
    }
    [void] onFiles_1($files) {
        try {
            $this.logUtil.putF_3(('Reading: ' + [JR]::str($files)), $this, 'onFiles')
            $index = 0
            for (; ($index -lt $files.Length); $index++) {
                $document = [DomHelper]::getInstance_0().createDocument_1($files[$index])
                $workAreaJPanel = [WorkAreaJPanel]::new().jinit_WorkAreaJPanel_2([WorkAreaDom]::new().jinit_WorkAreaDom_1($document), $this.getSize_0())
                $workAreaJPanel.setLayout_1([GridLayout]::new().jinit_GridLayout_2(1, 1))
                $this.add_1($workAreaJPanel)
            }
            $this.fileJDialog.setVisible_1($false)
        } catch {
            $jcaughtN90661 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN90661, [Exception])) {
                $e = $jcaughtN90661
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'onFiles', $e)
            } else {
                throw $jcaughtN90661
            }
        }
    }
    [void] newGraphics_0() {
        try {
            $newName = ('graphic' + [JR]::str([MyFrame]::numberOfWorkAreas))
            $dim = $this.getSize_0()
            $newDialog = [NewWorkAreaJDialog]::new().jinit_NewWorkAreaJDialog_4($this, $false, $dim, $newName)
        } catch {
            $jcaughtN91213 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN91213, [Exception])) {
                $e = $jcaughtN91213
            if ([LOGGING]::contains_1([LOGGING]::MENUEVENT)) {
                $this.guiLog.put_4($this.commonStrings.EXCEPTION, $this, 'newJMenuItemActionPerformed', $e)
            }
            } else {
                throw $jcaughtN91213
            }
        }
    }
    [void] openGraphics_0() {
        try {
            $this.logUtil.putF_3('Starting', $this, 'openImageJMenuItemActionPerformed')
            $this.fileJDialog.setVisible_1($true)
        } catch {
            $jcaughtN91541 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN91541, [Exception])) {
                $e = $jcaughtN91541
            if ([LOGGING]::contains_1([LOGGING]::MENUEVENT)) {
                $this.guiLog.put_4($this.commonStrings.EXCEPTION, $this, 'open', $e)
            }
            } else {
                throw $jcaughtN91541
            }
        }
    }
    [void] export_0() {
        try {
            $workAreaJPanel = $this.jTabbedPane.getSelectedComponent_0()
            $file = [File]::new().jinit_File_1(((([MyFrame]::SAVE_PATH + '/') + $workAreaJPanel.getName_0()) + $this.JAVAEXTENSION))
            $document = $workAreaJPanel.toDocument_0()
            $this.logUtil.putF_3(('Export: ' + [DomHelper]::getInstance_0().toString_1($document)), $this, 'exportJMenuItem1ActionPerformed')
            $this.xslHelper.export_3($file, (([MyFrame]::TEMPLATE_EXPORT_PATH + '/') + $this.JAVA_TEMPLATE), $document)
        } catch {
            $jcaughtN91781 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN91781, [Exception])) {
                $e = $jcaughtN91781
            if ([LOGGING]::contains_1([LOGGING]::MENUEVENT)) {
                $this.guiLog.put_4($this.commonStrings.EXCEPTION, $this, 'export', $e)
            }
            } else {
                throw $jcaughtN91781
            }
        }
    }
    [void] save_0() {
        try {
            $workAreaJPanel = $this.jTabbedPane.getSelectedComponent_0()
            [DomHelper]::getInstance_0().save_2([File]::new().jinit_File_1(((([MyFrame]::SAVE_PATH + '/') + $workAreaJPanel.getName_0()) + $this.SAVEEXTENSION)), $workAreaJPanel.toDocument_0())
        } catch {
            $jcaughtN92314 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN92314, [Exception])) {
                $e = $jcaughtN92314
            if ([LOGGING]::contains_1([LOGGING]::MENUEVENT)) {
                $this.guiLog.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.SAVE, $e)
            }
            } else {
                throw $jcaughtN92314
            }
        }
    }
    [void] onHashMap_1($hashMap) {
        $angleIncrementInteger = $hashMap.get_1([JInteger]::valueOf_1(0))
        $totalRotationInteger = $hashMap.get_1([JInteger]::valueOf_1(1))
        $this.getSelectedWorkArea_0().autoRotate_2($angleIncrementInteger.intValue_0(), $totalRotationInteger.intValue_0())
    }
    [object] getSelectedWorkArea_0() {
        return $this.jTabbedPane.getSelectedComponent_0()
        return $null
    }
    [void] updateSelectedWorkArea_0() {
        $numberOfTabs = $this.jTabbedPane.getTabCount_0()
        $index = 0
        for (; ($index -lt $numberOfTabs); $index++) {
            $workAreaJPanel = $this.jTabbedPane.getComponentAt_1($index)
            $workAreaJPanel.deselect_0()
        }
        $workAreaJPanel = $this.jTabbedPane.getSelectedComponent_0()
        if ((-not [JR]::isNull($workAreaJPanel))) {
            $workAreaJPanel.select_0()
        }
    }
    [void] add_1($newCanvasInterface) {
        try {
            [MyFrame]::numberOfWorkAreas++
            if (([MyFrame]::numberOfWorkAreas -eq [MyFrame]::MAXWORKAREAS)) {
                throw [JR]::throwable([Exception]::new().jinit_Exception_0())
            }
            $this.jTabbedPane.addTab_2($newCanvasInterface.getName_0(), $newCanvasInterface)
            $this.jTabbedPane.setSelectedComponent_1($newCanvasInterface)
            $animationThread = [Thread]::new().jinit_Thread_1($newCanvasInterface)
            $animationThread.start_0()
            $this.updateSelectedWorkArea_0()
        } catch {
            $jcaughtN93355 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN93355, [Exception])) {
                $e = $jcaughtN93355
            if ([LOGGING]::contains_1([LOGGING]::GRAPHICSCREATION)) {
                $this.guiLog.put_4($this.commonStrings.EXCEPTION, $this, 'addNewCanvas', $e)
            }
            } else {
                throw $jcaughtN93355
            }
        }
    }
    [void] keyPressed_1($keyEvent) {
        $this.getSelectedWorkArea_0().keyPressed_1($keyEvent)
    }
    [void] keyReleased_1($keyEvent) {
    }
    [void] keyTyped_1($keyEvent) {
    }
    static [void] main_1($args_) {
        try {
            [AngleFactory]::getInstance_0()
            [SmallIntegerSingletonFactory]::getInstance_0().init_0()
            [MyFrame]::new().jinit_MyFrame_0().show_0()
        } catch {
            $jcaughtN94008 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN94008, [Exception])) {
                $e = $jcaughtN94008
            $logUtil_l = [LogUtil]::getInstance_0()
            $logUtil_l.put_4([CommonStrings]::getInstance_0().EXCEPTION, $null, 'main', $e)
            } else {
                throw $jcaughtN94008
            }
        }
    }
}

class MyFrame_MyFrame_Anon_initComponents_1 : WindowAdapter {
    [object] $jouter = $null

    [void] initFields_MyFrame_MyFrame_Anon_initComponents_1() {
    }
        [object] jinit_MyFrame_MyFrame_Anon_initComponents_1_1($jouter_l) {
            $this.jinit_WindowAdapter_0()
            $this.initFields_MyFrame_MyFrame_Anon_initComponents_1()
            $this.jouter = $jouter_l
            return $this
        }
        [void] windowClosing_1($evt) {
            $this.jouter.exitForm_1($evt)
        }
}

class MyFrame_MyFrame_Anon_initComponents_2 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_MyFrame_MyFrame_Anon_initComponents_2() {
    }
        [object] jinit_MyFrame_MyFrame_Anon_initComponents_2_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_MyFrame_MyFrame_Anon_initComponents_2()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.jButton2ActionPerformed_1($evt)
        }
}

class MyFrame_MyFrame_Anon_initComponents_3 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_MyFrame_MyFrame_Anon_initComponents_3() {
    }
        [object] jinit_MyFrame_MyFrame_Anon_initComponents_3_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_MyFrame_MyFrame_Anon_initComponents_3()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.saveJButtonActionPerformed_1($evt)
        }
}

class MyFrame_MyFrame_Anon_initComponents_4 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_MyFrame_MyFrame_Anon_initComponents_4() {
    }
        [object] jinit_MyFrame_MyFrame_Anon_initComponents_4_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_MyFrame_MyFrame_Anon_initComponents_4()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.jButton1ActionPerformed_1($evt)
        }
}

class MyFrame_MyFrame_Anon_initComponents_5 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_MyFrame_MyFrame_Anon_initComponents_5() {
    }
        [object] jinit_MyFrame_MyFrame_Anon_initComponents_5_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_MyFrame_MyFrame_Anon_initComponents_5()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.openJButtonActionPerformed_1($evt)
        }
}

class MyFrame_MyFrame_Anon_initComponents_6 : MouseAdapter {
    [object] $jouter = $null

    [void] initFields_MyFrame_MyFrame_Anon_initComponents_6() {
    }
        [object] jinit_MyFrame_MyFrame_Anon_initComponents_6_1($jouter_l) {
            $this.jinit_MouseAdapter_0()
            $this.initFields_MyFrame_MyFrame_Anon_initComponents_6()
            $this.jouter = $jouter_l
            return $this
        }
        [void] mousePressed_1($evt) {
            $this.jouter.playJButtonMousePressed_1($evt)
        }
}

class MyFrame_MyFrame_Anon_initComponents_7 : MouseAdapter {
    [object] $jouter = $null

    [void] initFields_MyFrame_MyFrame_Anon_initComponents_7() {
    }
        [object] jinit_MyFrame_MyFrame_Anon_initComponents_7_1($jouter_l) {
            $this.jinit_MouseAdapter_0()
            $this.initFields_MyFrame_MyFrame_Anon_initComponents_7()
            $this.jouter = $jouter_l
            return $this
        }
        [void] mousePressed_1($evt) {
            $this.jouter.stopJjButtonMousePressed_1($evt)
        }
}

class MyFrame_MyFrame_Anon_initComponents_8 : JObject {
    static [string] $jinterfaces = ' ChangeListener '
    [object] $jouter = $null

    [void] initFields_MyFrame_MyFrame_Anon_initComponents_8() {
    }
        [object] jinit_MyFrame_MyFrame_Anon_initComponents_8_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_MyFrame_MyFrame_Anon_initComponents_8()
            $this.jouter = $jouter_l
            return $this
        }
        [void] stateChanged_1($evt) {
            $this.jouter.jTabbedPaneStateChanged_1($evt)
        }
}

class MyFrame_MyFrame_Anon_initComponents_9 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_MyFrame_MyFrame_Anon_initComponents_9() {
    }
        [object] jinit_MyFrame_MyFrame_Anon_initComponents_9_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_MyFrame_MyFrame_Anon_initComponents_9()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.fileJMenuActionPerformed_1($evt)
        }
}

class MyFrame_MyFrame_Anon_initComponents_10 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_MyFrame_MyFrame_Anon_initComponents_10() {
    }
        [object] jinit_MyFrame_MyFrame_Anon_initComponents_10_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_MyFrame_MyFrame_Anon_initComponents_10()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.newJMenuItemActionPerformed_1($evt)
        }
}

class MyFrame_MyFrame_Anon_initComponents_11 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_MyFrame_MyFrame_Anon_initComponents_11() {
    }
        [object] jinit_MyFrame_MyFrame_Anon_initComponents_11_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_MyFrame_MyFrame_Anon_initComponents_11()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.openJMenuItemActionPerformed_1($evt)
        }
}

class MyFrame_MyFrame_Anon_initComponents_12 : MouseAdapter {
    [object] $jouter = $null

    [void] initFields_MyFrame_MyFrame_Anon_initComponents_12() {
    }
        [object] jinit_MyFrame_MyFrame_Anon_initComponents_12_1($jouter_l) {
            $this.jinit_MouseAdapter_0()
            $this.initFields_MyFrame_MyFrame_Anon_initComponents_12()
            $this.jouter = $jouter_l
            return $this
        }
        [void] mousePressed_1($evt) {
            $this.jouter.saveJMenuItemMousePressed_1($evt)
        }
}

class MyFrame_MyFrame_Anon_initComponents_13 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_MyFrame_MyFrame_Anon_initComponents_13() {
    }
        [object] jinit_MyFrame_MyFrame_Anon_initComponents_13_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_MyFrame_MyFrame_Anon_initComponents_13()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.exportJMenuItem1ActionPerformed_1($evt)
        }
}

class MyFrame_MyFrame_Anon_initComponents_14 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_MyFrame_MyFrame_Anon_initComponents_14() {
    }
        [object] jinit_MyFrame_MyFrame_Anon_initComponents_14_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_MyFrame_MyFrame_Anon_initComponents_14()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.exitJMenuItemActionPerformed_1($evt)
        }
}

class MyFrame_MyFrame_Anon_initComponents_15 : MouseAdapter {
    [object] $jouter = $null

    [void] initFields_MyFrame_MyFrame_Anon_initComponents_15() {
    }
        [object] jinit_MyFrame_MyFrame_Anon_initComponents_15_1($jouter_l) {
            $this.jinit_MouseAdapter_0()
            $this.initFields_MyFrame_MyFrame_Anon_initComponents_15()
            $this.jouter = $jouter_l
            return $this
        }
        [void] mousePressed_1($evt) {
            $this.jouter.zoomInJMenuItemMousePressed_1($evt)
        }
}

class MyFrame_MyFrame_Anon_initComponents_16 : MouseAdapter {
    [object] $jouter = $null

    [void] initFields_MyFrame_MyFrame_Anon_initComponents_16() {
    }
        [object] jinit_MyFrame_MyFrame_Anon_initComponents_16_1($jouter_l) {
            $this.jinit_MouseAdapter_0()
            $this.initFields_MyFrame_MyFrame_Anon_initComponents_16()
            $this.jouter = $jouter_l
            return $this
        }
        [void] mousePressed_1($evt) {
            $this.jouter.zoomOutJMenuItemMousePressed_1($evt)
        }
}

class MyFrame_MyFrame_Anon_initComponents_17 : MouseAdapter {
    [object] $jouter = $null

    [void] initFields_MyFrame_MyFrame_Anon_initComponents_17() {
    }
        [object] jinit_MyFrame_MyFrame_Anon_initComponents_17_1($jouter_l) {
            $this.jinit_MouseAdapter_0()
            $this.initFields_MyFrame_MyFrame_Anon_initComponents_17()
            $this.jouter = $jouter_l
            return $this
        }
        [void] mousePressed_1($evt) {
            $this.jouter.explodeAllJMenuItemMousePressed_1($evt)
        }
}

class MyFrame_MyFrame_Anon_initComponents_18 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_MyFrame_MyFrame_Anon_initComponents_18() {
    }
        [object] jinit_MyFrame_MyFrame_Anon_initComponents_18_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_MyFrame_MyFrame_Anon_initComponents_18()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.frameJMenuActionPerformed_1($evt)
        }
}

class MyFrame_MyFrame_Anon_initComponents_19 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_MyFrame_MyFrame_Anon_initComponents_19() {
    }
        [object] jinit_MyFrame_MyFrame_Anon_initComponents_19_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_MyFrame_MyFrame_Anon_initComponents_19()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.centerJMenuItemActionPerformed_1($evt)
        }
}

class MyFrame_MyFrame_Anon_initComponents_20 : MouseAdapter {
    [object] $jouter = $null

    [void] initFields_MyFrame_MyFrame_Anon_initComponents_20() {
    }
        [object] jinit_MyFrame_MyFrame_Anon_initComponents_20_1($jouter_l) {
            $this.jinit_MouseAdapter_0()
            $this.initFields_MyFrame_MyFrame_Anon_initComponents_20()
            $this.jouter = $jouter_l
            return $this
        }
        [void] mousePressed_1($evt) {
            $this.jouter.autoExplodeJMenuItemMousePressed_1($evt)
        }
}

class MyFrame_MyFrame_Anon_initComponents_21 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_MyFrame_MyFrame_Anon_initComponents_21() {
    }
        [object] jinit_MyFrame_MyFrame_Anon_initComponents_21_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_MyFrame_MyFrame_Anon_initComponents_21()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.jMenuItem1ActionPerformed_1($evt)
        }
}

class MyFrame_MyFrame_Anon_initComponents_22 : MouseAdapter {
    [object] $jouter = $null

    [void] initFields_MyFrame_MyFrame_Anon_initComponents_22() {
    }
        [object] jinit_MyFrame_MyFrame_Anon_initComponents_22_1($jouter_l) {
            $this.jinit_MouseAdapter_0()
            $this.initFields_MyFrame_MyFrame_Anon_initComponents_22()
            $this.jouter = $jouter_l
            return $this
        }
        [void] mousePressed_1($evt) {
            $this.jouter.autoRotateGenerationJMenuItemMousePressed_1($evt)
        }
}


