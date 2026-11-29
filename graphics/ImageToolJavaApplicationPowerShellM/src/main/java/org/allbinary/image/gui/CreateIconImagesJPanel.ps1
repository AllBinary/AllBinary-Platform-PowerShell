# Generated Code Do Not Modify
# package org.allbinary.image.gui

class CreateIconImagesJPanel : JPanel {
    static [string] $jinterfaces = ' ImageProcessorInputCompositeInterface '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $imageProcessorInput = $null
    [object] $aboveJButton = $null

    [void] initFields_CreateIconImagesJPanel() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_CreateIconImagesJPanel_1($imageProcessorInput_l) {
        $this.jinit_JPanel_0()
        $this.initFields_CreateIconImagesJPanel()
        $this.initComponents_0()
        $this.imageProcessorInput = $imageProcessorInput_l
        $numberStringArray = [object[]]::new(101)
        $numberStringArray[0] = [JInteger]::toString_1([JR]::i32(-1))
        $index = 1
        for (; ($index -lt 100); $index++) {
            $numberStringArray[$index] = [JInteger]::toString_1($index)
        }
        $araster = $this.imageProcessorInput.getBufferedImageArray_0()[0].getAlphaRaster_0()
        if (([JR]::isNull($araster))) {
            [JSystem]::out.println_1('there is no Alpha channel!!!!!!!!!')
        } else {
            [JSystem]::out.println_1('Alpha channel found !')
        }
        return $this
    }
    [void] process_0() {
        [CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_process_1]::new().jinit_CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_process_1_1($this).start_0()
    }
    [object] getImageProcessorInput_0() {
        return $this.imageProcessorInput
        return $null
    }
    [void] setImageProcessorInput_1($imageProcessorInput_l) {
        $this.imageProcessorInput = $imageProcessorInput_l
    }
    [void] initComponents_0() {
        $this.aboveJButton = [JButton]::new().jinit_JButton_0()
        $this.aboveJButton.setText_1('Process')
        $this.aboveJButton.addActionListener_1([CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_initComponents_1]::new().jinit_CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_initComponents_1_1($this))
        $layout = [GroupLayout]::new().jinit_GroupLayout_1($this)
        $this.setLayout_1($layout)
        $layout.setHorizontalGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGroup_1($layout.createSequentialGroup_0().addComponent_1($this.aboveJButton).addGap_3(0, 335, [JShort]::MAX_VALUE)))
        $layout.setVerticalGroup_1($layout.createParallelGroup_1([GroupLayout]::Alignment.LEADING).addGroup_1($layout.createSequentialGroup_0().addContainerGap_0().addComponent_1($this.aboveJButton).addContainerGap_2(286, [JShort]::MAX_VALUE)))
    }
    [void] aboveJButtonActionPerformed_1($evt) {
        $this.process_0()
    }
}

class CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_process_1 : Thread {
    [object] $jouter = $null

    [void] initFields_CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_process_1() {
    }
        [object] jinit_CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_process_1_1($jouter_l) {
            $this.jinit_Thread_0()
            $this.initFields_CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_process_1()
            $this.jouter = $jouter_l
            return $this
        }
        [void] run_0() {
            $logUtil = [LogUtil]::getInstance_0()
            try {
                $imageUtil = [ImageUtil]::getInstance_0()
                $stringMaker = [StringMaker]::new().jinit_StringMaker_0()
                $imageProcessorInput = $this.jouter.getImageProcessorInput_0()
                $files = $imageProcessorInput.getFiles_0()
                $iconWidthList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
                $iconHeightList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
                $iconWidthList.add_1(864)
                $iconHeightList.add_1(864)
                $ANDROID = 'android-icon-'
                $IOS = 'ios-icon-'
                $size = $iconWidthList.size_0()
                $width = 0
                $height = 0
                $index2 = 0
                for (; ($index2 -lt $size); $index2++) {
                    $width = ($iconWidthList.get_1($index2)).intValue_0()
                    $height = ($iconHeightList.get_1($index2)).intValue_0()
                    $generatedBufferedImageArray = $imageUtil.createBufferedImage3_4($imageProcessorInput.getBufferedImageArray_0(), $width, $height, $true)
                    $imagePersistanceUtil = [ImagePersistanceUtil]::getInstance_0()
                    $index = 0
                    for (; ($index -lt $generatedBufferedImageArray.Length); $index++) {
                        $filePath = $files[$index].getAbsolutePath_0()
                        $endIndex = $filePath.lastIndexOf_1(92)
                        $path = $filePath.substring_2(0, [JR]::i32($endIndex + 1))
                        $stringMaker.delete_2(0, $stringMaker.length_0())
                        $stringMaker.append_1($path).append_1($ANDROID).appendint_1($width).append_1([CanvasStrings]::getInstance_0()._PNG)
                        $newFilePath = $stringMaker.toString_0()
                        $imagePersistanceUtil.saveWithBatik_2([AbFile]::createAbFile_1($newFilePath), $generatedBufferedImageArray[$index])
                        $stringMaker.delete_2(0, $stringMaker.length_0())
                        $stringMaker.append_1($path).append_1($IOS).appendint_1($width).append_1([CanvasStrings]::getInstance_0()._PNG)
                        $newFilePath = $stringMaker.toString_0()
                        $imagePersistanceUtil.saveWithBatik_2([AbFile]::createAbFile_1($newFilePath), $generatedBufferedImageArray[$index])
                    }
                }
                $this.jouter.getParent_0().repaint_0()
            } catch {
                $jcaughtN74279 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN74279, [Exception])) {
                    $e = $jcaughtN74279
                $logUtil.put_4($this.jouter.commonStrings.EXCEPTION, $this, $this.jouter.commonStrings.RUN, $e)
                } else {
                    throw $jcaughtN74279
                }
            }
        }
}

class CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_initComponents_1 : JObject {
    static [string] $jinterfaces = ' ActionListener '
    [object] $jouter = $null

    [void] initFields_CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_initComponents_1() {
    }
        [object] jinit_CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_initComponents_1_1($jouter_l) {
            $this.jinit_JObject_0()
            $this.initFields_CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_initComponents_1()
            $this.jouter = $jouter_l
            return $this
        }
        [void] actionPerformed_1($evt) {
            $this.jouter.aboveJButtonActionPerformed_1($evt)
        }
}


