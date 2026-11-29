# Generated Code Do Not Modify
# package org.allbinary.media.audio

class Sounds : JObject {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $soundStrings = $null
    [object] $soundsFactoryInterface = $null

    [void] initFields_Sounds() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.soundStrings = [SoundStrings]::getInstance_0()
    }
    [object] jinit_Sounds_1($soundsFactoryInterface_l) {
        $this.jinit_JObject_0()
        $this.initFields_Sounds()
        $this.soundsFactoryInterface = $soundsFactoryInterface_l
        return $this
    }
    [void] init_0() {
        $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.INIT)
        $commonLabels = [CommonLabels]::getInstance_0()
        $progressCanvas = [ProgressCanvasFactory]::getInstance_0()
        $this.soundsFactoryInterface.init_0()
        $soundInterfaceArray = $this.soundsFactoryInterface.getSoundInterfaceArray_0()
        $smallIntegerSingletonFactory = [SmallIntegerSingletonFactory]::getInstance_0()
        $indexInteger = $null
        $indexString = $null
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $i = 0
        for (; ($i -lt $soundInterfaceArray.Length); $i++) {
            $soundInterfaceCanBeNull = $soundInterfaceArray[$i]
            if ((-not [JR]::isNull($soundInterfaceCanBeNull))) {
                $indexInteger = $smallIntegerSingletonFactory.getAt_1($i)
                $indexString = $indexInteger.toString_0()
                $stringBuffer.delete_2(0, $stringBuffer.length_0())
                $stringBuffer.append_1($commonLabels.INDEX_LABEL)
                $stringBuffer.append_1($indexString)
                $stringBuffer.append_1($this.soundStrings.SOUND)
                $stringBuffer.append_1([JR]::getClass($soundInterfaceCanBeNull).getName_0())
                $this.logUtil.putF_3($stringBuffer.toString_0(), $this, $this.commonStrings.INIT)
                $soundInterfaceCanBeNull.init_0()
                $progressCanvas.addNormalPortion_2(100, [StringMaker]::new().jinit_StringMaker_0().append_1($this.soundStrings.INIT_SOUND).append_1($indexString).toString_0())
            }
        }
        $this.soundsFactoryInterface.setInitialized_1($true)
        $this.logUtil.putF_3($this.commonStrings.END, $this, $this.commonStrings.INIT)
    }
    [void] stopAll_0() {
        $this.logUtil.putF_3($this.commonStrings.START, $this, $this.soundStrings.STOP_ALL)
        $soundInterfaceArray = $this.soundsFactoryInterface.getSoundInterfaceArray_0()
        $progressCanvas = [ProgressCanvasFactory]::getInstance_0()
        $player = $null
        $index = 0
        for (; ($index -lt $soundInterfaceArray.Length); $index++) {
            if ((-not [JR]::isNull($soundInterfaceArray[$index]))) {
                $player = $soundInterfaceArray[$index].getPlayerP_0()
                if ((-not [JR]::isNull($player))) {
                    $player.stop_0()
                    $progressCanvas.addPortion_3(100, $this.soundStrings.STOPPING_SOUND, $index)
                }
            }
        }
    }
    [void] closeAll_0() {
        $this.logUtil.putF_3($this.commonStrings.START, $this, $this.soundStrings.CLOSE_ALL)
        $soundInterfaceArray = $this.soundsFactoryInterface.getSoundInterfaceArray_0()
        $progressCanvas = [ProgressCanvasFactory]::getInstance_0()
        $player = $null
        $index = 0
        for (; ($index -lt $soundInterfaceArray.Length); $index++) {
            if ((-not [JR]::isNull($soundInterfaceArray[$index]))) {
                $player = $soundInterfaceArray[$index].getPlayerP_0()
                if ((-not [JR]::isNull($player))) {
                    $player.close_0()
                    $progressCanvas.addPortion_3(100, $this.soundStrings.CLOSING_SOUND, $index)
                }
            }
        }
    }
}


