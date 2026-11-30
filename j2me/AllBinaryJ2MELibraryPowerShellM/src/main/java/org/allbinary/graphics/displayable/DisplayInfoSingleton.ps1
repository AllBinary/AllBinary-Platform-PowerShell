# Generated Code Do Not Modify
# package org.allbinary.graphics.displayable

class DisplayInfoSingleton : JObject {
    [object] $logUtil = $null
    [object] $commonLabels = $null
    [object] $commonSeps = $null
    [object] $commonStrings = $null
    [object] $ORIENTATION = $null
    [object] $ADJUSTING_FOR_SCALING_IN_PORTRAIT = $null
    [object] $ADJUSTING_FOR_SCALING_IN_LANDSCAPE = $null
    [object] $last_0 = $null
    [object] $lastHalf = $null
    [object] $full_0 = $null
    [object] $top = 0
    [object] $left = 0
    [object] $xOffset = 0
    [object] $yOffset = 0
    [object] $scaleLargestTo = 0.0
    [object] $WIDTH = 0
    [object] $HEIGHT = 0
    [object] $CUSTOM_WIDTH = 0
    [object] $CUSTOM_HEIGHT = 0
    [object] $scalableListener = $null
    [object] $displayRatio = 0.0
    [object] $ratio = 0.0
    [object] $SET_LAST_SIZE_METHOD_NAME = $null
    [object] $FULL_WIDTH = $null
    [object] $FULL_HEIGHT = $null
    [object] $LAST_WIDTH = $null
    [object] $LAST_HEIGHT = $null
    [object] $PORTRAIT = $null
    [object] $LANDSCAPE = $null
    [object] $displayChangeEvent = $null
    [object] $FIRE_METHOD_NAME = $null
    [object] $REASON = $null
    [object] $UPDATE_FROM_ORIENTATION_CHANGE = $null
    [object] $list = $null
    [object] $DISPLAY_INFO = $null
    [object] $FULL_4 = $null
    [object] $LAST_4 = $null
    [object] $LAST_HALF = $null
    static [object] $SINGLETON = $null

    static DisplayInfoSingleton() {
        [DisplayInfoSingleton]::SINGLETON = [DisplayInfoSingleton]::new().jinit_DisplayInfoSingleton_0()
    }

    [void] initFields_DisplayInfoSingleton() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonLabels = [CommonLabels]::getInstance_0()
        $this.commonSeps = [CommonSeps]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.ORIENTATION = 'ORIENTATION'
        $this.ADJUSTING_FOR_SCALING_IN_PORTRAIT = 'Adjusting for Scaling in portrait display ratio: '
        $this.ADJUSTING_FOR_SCALING_IN_LANDSCAPE = 'Adjusting for Scaling in landscape display ratio: '
        $this.last_0 = [int[]]::new(4)
        $this.lastHalf = [int[]]::new(4)
        $this.full_0 = [int[]]::new(4)
        $this.WIDTH = 0
        $this.HEIGHT = 1
        $this.CUSTOM_WIDTH = 2
        $this.CUSTOM_HEIGHT = 3
        $this.scalableListener = [BaseScalable]::new().jinit_BaseScalable_0()
        $this.ratio = [JR]::f32(1.0)
        $this.SET_LAST_SIZE_METHOD_NAME = 'setLastSize'
        $this.FULL_WIDTH = ' FullWidth: '
        $this.FULL_HEIGHT = ' FullHeight: '
        $this.LAST_WIDTH = 'LastWidth: '
        $this.LAST_HEIGHT = ' LastHeight: '
        $this.PORTRAIT = 'Portrait'
        $this.LANDSCAPE = 'Landscape'
        $this.displayChangeEvent = [DisplayChangeEvent]::new().jinit_DisplayChangeEvent_1($this)
        $this.FIRE_METHOD_NAME = 'fire'
        $this.REASON = 'reason: '
        $this.UPDATE_FROM_ORIENTATION_CHANGE = 'Updating from Orientation Change '
        $this.list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.DISPLAY_INFO = 'Display Info: '
        $this.FULL_4 = 'full'
        $this.LAST_4 = 'last'
        $this.LAST_HALF = 'lastHalf'
    }
    static [object] getInstance_0() {
        return [DisplayInfoSingleton]::SINGLETON
        return $null
    }
    [object] jinit_DisplayInfoSingleton_0() {
        $this.jinit_JObject_0()
        $this.initFields_DisplayInfoSingleton()
        $size = $this.last_0.Length
        $index = 0
        for (; ($index -lt $size); $index++) {
            $this.last_0[$index] = 0
            $this.lastHalf[$index] = 0
            $this.full_0[$index] = 0
        }
        if ([AndroidUtil]::isAndroid_0()) {
            $this.scaleLargestTo = 640.0
        } else {
            $this.scaleLargestTo = 1080.0
        }
        return $this
    }
    [object] getLastHalf_0() {
        return $this.lastHalf
        return $null
    }
    [object] getLast_0() {
        return $this.last_0
        return $null
    }
    [object] getFull_0() {
        return $this.full_0
        return $null
    }
    [object] getScaleLargestTo_0() {
        return $this.scaleLargestTo
        return $null
    }
    [void] setScaleLargestTo_1($scaleLargestTo_l) {
        $this.scaleLargestTo = [JR]::f32($scaleLargestTo_l)
    }
    [void] setLastSize_3($aLastWidth, $aLastHeight, $reason_l) {
        if ((($this.full_0[$this.WIDTH] -ne $aLastWidth) -or ($this.full_0[$this.HEIGHT] -ne $aLastHeight))) {
            $this.setLastSizeForce_3($aLastWidth, $aLastHeight, $reason_l)
        }
    }
    [void] setLastSizeForce_3($aLastWidth, $aLastHeight, $reason_l) {
        $stringMaker = [StringMaker]::new().jinit_StringMaker_0()
        $this.logUtil.putF_3($stringMaker.append_1([CommonLabels]::getInstance_0().START_LABEL).append_1($reason_l).toString_0(), $this, $this.SET_LAST_SIZE_METHOD_NAME)
        $aFullWidth = $aLastWidth
        $aFullHeight = $aLastHeight
        $stringMaker.delete_2(0, $stringMaker.length_0())
        $this.logUtil.putF_3($stringMaker.append_1($this.FULL_WIDTH).appendint_1($aFullWidth).append_1($this.FULL_HEIGHT).appendint_1($aFullHeight).append_1($this.toString_0()).toString_0(), $this, $this.SET_LAST_SIZE_METHOD_NAME)
        $operatingSystemInterface = [OperatingSystemFactory]::getInstance_0().getOperatingSystemInstance_0()
        if ($operatingSystemInterface.isOverScan_0()) {
            $aLastWidth = [JR]::idiv([JR]::imul($aLastWidth, $operatingSystemInterface.getOverScanXPercent_0()), 100)
            $aLastHeight = [JR]::idiv([JR]::imul($aLastHeight, $operatingSystemInterface.getOverScanYPercent_0()), 100)
        }
        if ($operatingSystemInterface.isScalable_0()) {
            if ($this.isPortraitWH_2($aLastWidth, $aLastHeight)) {
                if (([JR]::f32($aLastHeight) -gt $this.scaleLargestTo)) {
                    $this.displayRatio = [JR]::f32($this.scaleLargestTo / [JR]::f32($aLastHeight))
                    $this.ratio = [JR]::f32([JR]::f32($aLastHeight) / $this.scaleLargestTo)
                    $stringMaker.delete_2(0, $stringMaker.length_0())
                    $this.logUtil.putF_3($stringMaker.append_1($this.ADJUSTING_FOR_SCALING_IN_PORTRAIT).appendfloat_1($this.displayRatio).toString_0(), $this, $this.SET_LAST_SIZE_METHOD_NAME)
                    $aLastWidth = [JR]::d2i(([JR]::f32([JR]::f32($aLastWidth) * $this.displayRatio)))
                    $aLastHeight = [JR]::d2i(([JR]::f32([JR]::f32($aLastHeight) * $this.displayRatio)))
                    $this.scalableListener.scale_1($this.ratio)
                } else {
                    $this.ratio = [JR]::f32(1.0)
                    $this.scalableListener.scale_1($this.ratio)
                }
            } else {
                if (([JR]::f32($aLastWidth) -gt $this.scaleLargestTo)) {
                    $this.displayRatio = [JR]::f32($this.scaleLargestTo / [JR]::f32($aLastWidth))
                    $this.ratio = [JR]::f32([JR]::f32($aLastWidth) / $this.scaleLargestTo)
                    $stringMaker.delete_2(0, $stringMaker.length_0())
                    $this.logUtil.putF_3($stringMaker.append_1($this.ADJUSTING_FOR_SCALING_IN_LANDSCAPE).appendfloat_1($this.displayRatio).toString_0(), $this, $this.SET_LAST_SIZE_METHOD_NAME)
                    $aLastWidth = [JR]::d2i(([JR]::f32([JR]::f32($aLastWidth) * $this.displayRatio)))
                    $aLastHeight = [JR]::d2i(([JR]::f32([JR]::f32($aLastHeight) * $this.displayRatio)))
                    $this.scalableListener.scale_1($this.ratio)
                } else {
                    $this.ratio = [JR]::f32(1.0)
                    $this.scalableListener.scale_1($this.ratio)
                }
            }
        }
        $stringMaker.delete_2(0, $stringMaker.length_0())
        $this.logUtil.putF_3($stringMaker.append_1($this.LAST_WIDTH).appendint_1($aLastWidth).append_1($this.LAST_HEIGHT).appendint_1($aLastHeight).toString_0(), $this, $this.SET_LAST_SIZE_METHOD_NAME)
        $this.xOffset = [JR]::i32($aFullWidth - $aLastWidth)
        $this.yOffset = [JR]::i32($aFullHeight - $aLastHeight)
        $this.left = $this.scalableListener.getLeft_1($this.xOffset)
        $this.top = $this.scalableListener.getTop_1($this.yOffset)
        $this.full_0[$this.WIDTH] = $aFullWidth
        $this.full_0[$this.HEIGHT] = $aFullHeight
        $this.last_0[$this.WIDTH] = $aLastWidth
        $this.lastHalf[$this.WIDTH] = (([int]$this.last_0[$this.WIDTH] -shr 1))
        $this.last_0[$this.HEIGHT] = $aLastHeight
        $this.lastHalf[$this.HEIGHT] = (([int]$this.last_0[$this.HEIGHT] -shr 1))
        [SWTJOGLProcessor]::getInstance_0().setCustom_3($aLastWidth, $aLastHeight, $this.ratio)
        $this.add_1($this.SET_LAST_SIZE_METHOD_NAME)
    }
    [object] isPortraitWH_2($lastWidth, $lastHeight) {
        if (($lastHeight -gt $lastWidth)) {
            return $true
        } else {
            return $false
        }
        return $null
    }
    [object] isPortrait_0() {
        return $this.isPortraitWH_2($this.last_0[$this.WIDTH], $this.last_0[$this.HEIGHT])
        return $null
    }
    [void] add_1($reason_l) {
        $stringMaker = [StringMaker]::new().jinit_StringMaker_0()
        $this.logUtil.putF_3($stringMaker.append_1($this.REASON).append_1($reason_l).toString_0(), $this, $this.FIRE_METHOD_NAME)
        $stringMaker.delete_2(0, $stringMaker.length_0())
        $this.logUtil.putF_3($this.toStringAppend_1($stringMaker), $this, $this.FIRE_METHOD_NAME)
        $this.list.add_1($reason_l)
    }
    [void] process_0() {
        try {
            if (($this.list.size_0() -gt 0)) {
                $this.processForced_0()
            }
            $this.list.clear_0()
        } catch {
            $jcaughtN74762 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN74762, [Exception])) {
                $e = $jcaughtN74762
            [PreLogUtil]::putOE_4($this.commonStrings.EXCEPTION, $this, $this.FIRE_METHOD_NAME, $e)
            } else {
                throw $jcaughtN74762
            }
        }
    }
    [void] processForced_0() {
        try {
            $swtJOGLProcessor = [SWTJOGLProcessor]::getInstance_0()
            $swtJOGLProcessor.clear_0()
            [DisplayChangeEventHandler]::getInstance_0().fireEvent_1($this.displayChangeEvent)
            [LastDisplayChangeEventHandler]::getInstance_0().fireEvent_1($this.displayChangeEvent)
            $swtJOGLProcessor.onSurfaceChanged_0()
        } catch {
            $jcaughtN74970 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN74970, [Exception])) {
                $e = $jcaughtN74970
            [PreLogUtil]::putOE_4($this.commonStrings.EXCEPTION, $this, $this.FIRE_METHOD_NAME, $e)
            } else {
                throw $jcaughtN74970
            }
        }
    }
    [void] update_2($displayable, $reason_l) {
        $aLastWidth = $displayable.getWidth_0()
        $aLastHeight = $displayable.getHeight_0()
        $aFullWidth = $aLastWidth
        $aFullHeight = $aLastHeight
        $stringMaker = [StringMaker]::new().jinit_StringMaker_0()
        $this.logUtil.putF_3($stringMaker.append_1([CommonLabels]::getInstance_0().START_LABEL).append_1($reason_l).append_1($this.LAST_WIDTH).appendint_1($aLastWidth).append_1($this.LAST_HEIGHT).appendint_1($aLastHeight).append_1($this.commonSeps.SPACE).append_1($this.toString_0()).toString_0(), $this, $this.commonStrings.UPDATE)
        if ((($aLastWidth -gt 0) -and ($aLastHeight -gt 0))) {
            $features = [Features]::getInstance_0()
            $openGLFeatureFactory = [OpenGLFeatureFactory]::getInstance_0()
            if ((((-not $features.isDefault_1($openGLFeatureFactory.OPENGL)) -or ($this.last_0[$this.WIDTH] -ne $aLastWidth)) -or ($this.last_0[$this.HEIGHT] -ne $aLastHeight))) {
                $stringMaker.delete_2(0, $stringMaker.length_0())
                $this.logUtil.putF_3($stringMaker.append_1($this.UPDATE_FROM_ORIENTATION_CHANGE).toString_0(), $this, $this.commonStrings.UPDATE)
                $operatingSystemInterface = [OperatingSystemFactory]::getInstance_0().getOperatingSystemInstance_0()
                if ($operatingSystemInterface.isOverScan_0()) {
                    $aLastWidth = [JR]::idiv([JR]::imul($aLastWidth, $operatingSystemInterface.getOverScanXPercent_0()), 100)
                    $aLastHeight = [JR]::idiv([JR]::imul($aLastHeight, $operatingSystemInterface.getOverScanYPercent_0()), 100)
                }
                if ($operatingSystemInterface.isScalable_0()) {
                    if ($this.isPortraitWH_2($aLastWidth, $aLastHeight)) {
                        if (([JR]::f32($aLastHeight) -gt $this.scaleLargestTo)) {
                            $this.displayRatio = [JR]::f32($this.scaleLargestTo / [JR]::f32($aLastHeight))
                            $this.ratio = [JR]::f32([JR]::f32($aLastHeight) / $this.scaleLargestTo)
                            $stringMaker.delete_2(0, $stringMaker.length_0())
                            $this.logUtil.putF_3($stringMaker.append_1($this.ADJUSTING_FOR_SCALING_IN_PORTRAIT).appendfloat_1($this.displayRatio).toString_0(), $this, $this.commonStrings.UPDATE)
                            $aLastWidth = [JR]::d2i(([JR]::f32([JR]::f32($aLastWidth) * $this.displayRatio)))
                            $aLastHeight = [JR]::d2i(([JR]::f32([JR]::f32($aLastHeight) * $this.displayRatio)))
                            $this.scalableListener.scale_1($this.ratio)
                        } else {
                            $this.ratio = [JR]::f32(1.0)
                            $this.scalableListener.scale_1($this.ratio)
                        }
                    } else {
                        if (([JR]::f32($aLastWidth) -gt $this.scaleLargestTo)) {
                            $this.displayRatio = [JR]::f32($this.scaleLargestTo / [JR]::f32($aLastWidth))
                            $this.ratio = [JR]::f32([JR]::f32($aLastWidth) / $this.scaleLargestTo)
                            $stringMaker.delete_2(0, $stringMaker.length_0())
                            $this.logUtil.putF_3($stringMaker.append_1($this.ADJUSTING_FOR_SCALING_IN_LANDSCAPE).appendfloat_1($this.displayRatio).toString_0(), $this, $this.commonStrings.UPDATE)
                            $aLastWidth = [JR]::d2i(([JR]::f32([JR]::f32($aLastWidth) * $this.displayRatio)))
                            $aLastHeight = [JR]::d2i(([JR]::f32([JR]::f32($aLastHeight) * $this.displayRatio)))
                            $this.scalableListener.scale_1($this.ratio)
                        } else {
                            $this.ratio = [JR]::f32(1.0)
                            $this.scalableListener.scale_1($this.ratio)
                        }
                    }
                }
                $stringMaker.delete_2(0, $stringMaker.length_0())
                $this.logUtil.putF_3($stringMaker.append_1($this.UPDATE_FROM_ORIENTATION_CHANGE).append_1($this.LAST_WIDTH).appendint_1($aLastWidth).append_1($this.LAST_HEIGHT).appendint_1($aLastHeight).toString_0(), $this, $this.commonStrings.UPDATE)
                $this.xOffset = [JR]::i32($aFullWidth - $aLastWidth)
                $this.yOffset = [JR]::i32($aFullHeight - $aLastHeight)
                $this.left = $this.scalableListener.getLeft_1($this.xOffset)
                $this.top = $this.scalableListener.getTop_1($this.yOffset)
                $this.full_0[$this.WIDTH] = $aFullWidth
                $this.full_0[$this.HEIGHT] = $aFullHeight
                $this.last_0[$this.WIDTH] = $aLastWidth
                $this.lastHalf[$this.WIDTH] = (([int]$this.last_0[$this.WIDTH] -shr 1))
                $this.last_0[$this.HEIGHT] = $aLastHeight
                $this.lastHalf[$this.HEIGHT] = (([int]$this.last_0[$this.HEIGHT] -shr 1))
                [SWTJOGLProcessor]::getInstance_0().setCustom_3($aLastWidth, $aLastHeight, $this.ratio)
                $this.add_1($this.commonStrings.UPDATE)
            }
        }
    }
    [object] toString_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        return $this.toStringAppend_1($stringBuffer)
        return $null
    }
    [object] toStringAppend_1($stringBuffer) {
        $stringBuffer.append_1($this.DISPLAY_INFO)
        $stringBuffer.append_1($this.FULL_4)
        $stringBuffer.append_1($this.commonLabels.WIDTH_LABEL)
        $stringBuffer.appendint_1($this.full_0[$this.WIDTH])
        $stringBuffer.append_1($this.commonSeps.SPACE)
        $stringBuffer.append_1($this.FULL_4)
        $stringBuffer.append_1($this.commonLabels.HEIGHT_LABEL)
        $stringBuffer.appendint_1($this.full_0[$this.HEIGHT])
        $stringBuffer.append_1($this.commonSeps.SPACE)
        $stringBuffer.append_1($this.LAST_4)
        $stringBuffer.append_1($this.commonLabels.WIDTH_LABEL)
        $stringBuffer.appendint_1($this.last_0[$this.WIDTH])
        $stringBuffer.append_1($this.commonSeps.SPACE)
        $stringBuffer.append_1($this.LAST_4)
        $stringBuffer.append_1($this.commonLabels.HEIGHT_LABEL)
        $stringBuffer.appendint_1($this.last_0[$this.HEIGHT])
        $stringBuffer.append_1($this.commonSeps.SPACE)
        $stringBuffer.append_1($this.LAST_HALF)
        $stringBuffer.append_1($this.commonLabels.WIDTH_LABEL)
        $stringBuffer.appendint_1($this.lastHalf[$this.WIDTH])
        $stringBuffer.append_1($this.commonSeps.SPACE)
        $stringBuffer.append_1($this.LAST_HALF)
        $stringBuffer.append_1($this.commonLabels.HEIGHT_LABEL)
        $stringBuffer.appendint_1($this.lastHalf[$this.HEIGHT])
        $stringBuffer.append_1($this.commonSeps.SPACE)
        $stringBuffer.append_1($(if ($this.isPortrait_0()) { ,($this.PORTRAIT) } else { ,($this.LANDSCAPE) }))
        return $stringBuffer.toString_0()
        return $null
    }
    [object] getTop_0() {
        return $this.top
        return $null
    }
    [object] getLeft_0() {
        return $this.left
        return $null
    }
    [object] getLastWidth_0() {
        return $this.last_0[$this.WIDTH]
        return $null
    }
    [object] getLastHeight_0() {
        return $this.last_0[$this.HEIGHT]
        return $null
    }
    [object] getLastHalfWidth_0() {
        return $this.lastHalf[$this.WIDTH]
        return $null
    }
    [object] getLastHalfHeight_0() {
        return $this.lastHalf[$this.HEIGHT]
        return $null
    }
    [object] getCustomLastWidth_0() {
        return $this.last_0[$this.CUSTOM_WIDTH]
        return $null
    }
    [object] getCustomLastHeight_0() {
        return $this.last_0[$this.CUSTOM_HEIGHT]
        return $null
    }
    [object] getRawLastWidth_0() {
        return $this.last_0[$this.WIDTH]
        return $null
    }
    [object] getRawLastHeight_0() {
        return $this.last_0[$this.HEIGHT]
        return $null
    }
    [void] setCustom_2($width_l, $height_l) {
        $this.last_0[$this.CUSTOM_WIDTH] = $width_l
        $this.lastHalf[$this.CUSTOM_WIDTH] = (([int]$this.last_0[$this.CUSTOM_WIDTH] -shr 1))
        $this.last_0[$this.CUSTOM_HEIGHT] = $height_l
        $this.lastHalf[$this.CUSTOM_HEIGHT] = (([int]$this.last_0[$this.CUSTOM_HEIGHT] -shr 1))
    }
    [void] setScalableListener_1($scalableListener_l) {
        $this.scalableListener = $scalableListener_l
    }
    [object] getScalableListener_0() {
        return $this.scalableListener
        return $null
    }
    [object] getRatio_0() {
        return $this.ratio
        return $null
    }
    [object] getDisplayRatio_0() {
        return $this.displayRatio
        return $null
    }
    [void] setOffset_2($left_l, $top_l) {
        $this.left = $left_l
    }
    [object] getxOffset_0() {
        return $this.xOffset
        return $null
    }
    [object] getyOffset_0() {
        return $this.yOffset
        return $null
    }
}


