# Generated Code Do Not Modify
# package org.allbinary.graphics.canvas.transition.progress

class AndroidBasicTitleProgressBar : ProgressCanvas {
    static [string] $jinterfaces = ' DisplayChangeEventListener '
    [object] $showTitleProgressBarRunnable = $null
    [object] $dismissTitleProgressBarRunnable = $null
    [object] $titleProgressDialogPortionSetProgressRunnable = $null
    [object] $titleProgressDialogSetProgressRunnable = $null
    [object] $midletActivity = $null
    [object] $portion = 0
    [object] $IMAGE_5 = $null
    [object] $image_0 = $null
    [object] $animation = $null
    static [object] $RESOURCE = 'ProgressImage'
    static [object] $background = 0

    [void] initFields_AndroidBasicTitleProgressBar() {
        $this.showTitleProgressBarRunnable = [NullRunnable]::getInstance_0()
        $this.dismissTitleProgressBarRunnable = [NullRunnable]::getInstance_0()
        $this.titleProgressDialogPortionSetProgressRunnable = [NullRunnable]::getInstance_0()
        $this.titleProgressDialogSetProgressRunnable = [NullRunnable]::getInstance_0()
        $this.midletActivity = [AndroidUtil]::NULL_ACTIVITY
        $this.portion = 0
        $this.IMAGE_5 = [object[]]::new(4)
        $this.image_0 = [NullImage]::NULL_IMAGE
        $this.animation = [NullAnimationFactory]::getFactoryInstance_0().getInstance_1(0)
    }
    [object] jinit_AndroidBasicTitleProgressBar_3($title, $backgroundBasicColor_l, $foregroundBasicColor) {
        $this.jinit_ProgressCanvas_3($title, $backgroundBasicColor_l, $foregroundBasicColor)
        $this.initFields_AndroidBasicTitleProgressBar()
        $this.init_0()
        [DisplayChangeEventHandler]::getInstance_0().addListenerInterface_1($this)
        $size = $this.IMAGE_5.Length
        $index = 0
        for (; ($index -lt $size); $index++) {
            $this.IMAGE_5[$index] = [NullImage]::NULL_IMAGE
        }
        return $this
    }
    [void] init_0() {
        try {
            if (([AndroidBasicTitleProgressBar]::background -ne 0)) {
                [ResourceUtil]::getInstance_0().addResource_2([AndroidBasicTitleProgressBar]::RESOURCE, [AndroidBasicTitleProgressBar]::background)
                [GameFeatureImageCacheFactory]::init_0()
                $this.image_0 = [ImageCacheFactory]::getInstance_0().getWithKey_1([AndroidBasicTitleProgressBar]::RESOURCE)
            }
        } catch {
            $jcaughtN86630 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN86630, [Exception])) {
                $e = $jcaughtN86630
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.INIT, $e)
            } else {
                throw $jcaughtN86630
            }
        }
    }
    [void] initActivity_1($activity) {
        try {
            if ((-not [JR]::eq($this.midletActivity, $activity))) {
                $this.midletActivity = $activity
                $this.showTitleProgressBarRunnable = [ShowTitleProgressBarRunnable]::new().jinit_ShowTitleProgressBarRunnable_2($this.midletActivity, $this)
                $this.dismissTitleProgressBarRunnable = [DismissTitleProgressBarRunnable]::new().jinit_DismissTitleProgressBarRunnable_2($this.midletActivity, $this)
                $this.titleProgressDialogSetProgressRunnable = [TitleProgressBarSetProgressRunnable]::new().jinit_TitleProgressBarSetProgressRunnable_2($this.midletActivity, $this)
                $this.titleProgressDialogPortionSetProgressRunnable = [TitleProgressBarPortionSetProgressRunnable]::new().jinit_TitleProgressBarPortionSetProgressRunnable_2($this.midletActivity, $this)
                $this.loadProgressImages_0()
            }
            $this.updateCurrent_0()
        } catch {
            $jcaughtN86969 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN86969, [Exception])) {
                $e = $jcaughtN86969
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.INIT, $e)
            } else {
                throw $jcaughtN86969
            }
        }
    }
    [void] updateCurrent_0() {
        try {
            if ((-not $this.isBackground_0())) {
                $this.animation = [NullAnimationFactory]::getFactoryInstance_0().getInstance_1(0)
            } elseif (([AndroidBasicTitleProgressBar]::background -ne 0)) {
                $displayInfo_l = [DisplayInfoSingleton]::getInstance_0()
                $currentImage = $null
                if ($displayInfo_l.isPortrait_0()) {
                    $currentImage = $this.getImage_1(0)
                } else {
                    $currentImage = $this.getImage_1(2)
                }
                if (([JR]::isNull($currentImage))) {
                    $this.animation = [NullAnimationFactory]::getFactoryInstance_0().getInstance_1(0)
                } else {
                    $this.animation = [ImageAnimation]::new().jinit_ImageAnimation_2($currentImage, [AnimationBehavior]::getInstance_0())
                }
            }
        } catch {
            $jcaughtN87420 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN87420, [Exception])) {
                $e = $jcaughtN87420
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.UPDATE, $e)
            } else {
                throw $jcaughtN87420
            }
        }
    }
    [void] onEvent_1($eventObject) {
        [ForcedLogUtil]::log_2([EventStrings]::getInstance_0().PERFORMANCE_MESSAGE, $this)
    }
    [void] onDisplayChangeEvent_1($displayChangeEvent) {
        try {
            $this.loadProgressImages_0()
            $this.updateCurrent_0()
        } catch {
            $jcaughtN88100 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN88100, [Exception])) {
                $e = $jcaughtN88100
            $this.logUtil.putF_3(($this.commonStrings.EXCEPTION_LABEL + [ExceptionUtil]::getInstance_0().getStackTrace_1($e)), $this, $this.canvasStrings.ON_DISPLAY_CHANGE_EVENT)
            $this.animation = [NullAnimationFactory]::getFactoryInstance_0().getInstance_1(0)
            } else {
                throw $jcaughtN88100
            }
        }
    }
    [void] loadProgressImages_0() {
        try {
            $displayInfo_l = [DisplayInfoSingleton]::getInstance_0()
            $lastWidth = $displayInfo_l.getLastWidth_0()
            $lastHeight = $displayInfo_l.getLastHeight_0()
            if ($displayInfo_l.isPortraitWH_2($lastWidth, $lastHeight)) {
                $this.setImages_3(0, $lastWidth, $lastHeight)
            } else {
                $this.setImages_3(2, $lastWidth, $lastHeight)
            }
        } catch {
            $jcaughtN88386 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN88386, [IllegalArgumentException])) {
                $e = $jcaughtN88386
            $this.logUtil.putF_3(('IllegalArgumentException ' + [ExceptionUtil]::getInstance_0().getStackTrace_1($e)), $this, 'loadProgressImages')
            $this.animation = [NullAnimationFactory]::getFactoryInstance_0().getInstance_1(0)
            } elseif ([JR]::instanceOf($jcaughtN88386, [Exception])) {
                $e = $jcaughtN88386
            $this.logUtil.putF_3(($this.commonStrings.EXCEPTION_LABEL + [ExceptionUtil]::getInstance_0().getStackTrace_1($e)), $this, 'loadProgressImages')
            $this.animation = [NullAnimationFactory]::getFactoryInstance_0().getInstance_1(0)
            } else {
                throw $jcaughtN88386
            }
        }
    }
    [object] isInitialized_0() {
        if ((-not [JR]::eq($this.midletActivity, [AndroidUtil]::NULL_ACTIVITY))) {
            return $true
        } else {
            return $false
        }
        return $null
    }
    [void] start_0() {
        try {
            $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.START_METHOD_NAME)
            ([ProgressCanvas]$this).start_0()
            $this.midletActivity.runOnUiThread_1($this.showTitleProgressBarRunnable)
        } catch {
            $jcaughtN89098 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN89098, [Exception])) {
                $e = $jcaughtN89098
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.START_METHOD_NAME, $e)
            } else {
                throw $jcaughtN89098
            }
        }
    }
    [void] end_0() {
        try {
            $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.END_METHOD_NAME)
            $this.midletActivity.runOnUiThread_1($this.dismissTitleProgressBarRunnable)
            ([ProgressCanvas]$this).end_0()
        } catch {
            $jcaughtN89370 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN89370, [Exception])) {
                $e = $jcaughtN89370
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.END_METHOD_NAME, $e)
            } else {
                throw $jcaughtN89370
            }
        }
    }
    [void] addEarlyPortion_3($value_l, $text_l, $index) {
        try {
            $this.portion = $value_l
            ([ProgressCanvas]$this).addEarlyPortion_3($value_l, $text_l, $index)
            if ((-not [JR]::eq($this.midletActivity, [AndroidUtil]::NULL_ACTIVITY))) {
                $this.midletActivity.runOnUiThread_1($this.titleProgressDialogPortionSetProgressRunnable)
            }
        } catch {
            $jcaughtN89642 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN89642, [Exception])) {
                $e = $jcaughtN89642
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.ADD_PORTION, $e)
            } else {
                throw $jcaughtN89642
            }
        }
    }
    [void] addPortion_3($value_l, $text_l, $index) {
        try {
            $this.portion = $value_l
            ([ProgressCanvas]$this).addPortion_3($value_l, $text_l, $index)
            $this.midletActivity.runOnUiThread_1($this.titleProgressDialogPortionSetProgressRunnable)
        } catch {
            $jcaughtN89987 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN89987, [Exception])) {
                $e = $jcaughtN89987
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.ADD_PORTION, $e)
            } else {
                throw $jcaughtN89987
            }
        }
    }
    [void] addNormalPortion_2($value_l, $text_l) {
        try {
            $this.portion = $value_l
            ([ProgressCanvas]$this).addNormalPortion_2($value_l, $text_l)
            $this.midletActivity.runOnUiThread_1($this.titleProgressDialogPortionSetProgressRunnable)
        } catch {
            $jcaughtN90289 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN90289, [Exception])) {
                $e = $jcaughtN90289
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.ADD_PORTION, $e)
            } else {
                throw $jcaughtN90289
            }
        }
    }
    [void] setValue_1($value_l) {
        try {
            ([ProgressCanvas]$this).setValue_1($value_l)
            $this.midletActivity.runOnUiThread_1($this.titleProgressDialogSetProgressRunnable)
        } catch {
            $jcaughtN90570 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN90570, [Exception])) {
                $e = $jcaughtN90570
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'setValue', $e)
            } else {
                throw $jcaughtN90570
            }
        }
    }
    [void] waitUntilDisplayed_0() {
    }
    [void] setImages_3($index, $lastWidth, $lastHeight) {
        $image_l = $this.image_0
        if ((-not [JR]::eq($image_l, [NullImage]::NULL_IMAGE))) {
            if ([Features]::getInstance_0().isFeature_1([MainFeatureFactory]::getInstance_0().FULL_SCREEN)) {
                if (([JR]::eq($this.IMAGE_5[$index], [NullImage]::NULL_IMAGE))) {
                    $this.IMAGE_5[$index] = [ImageScaleUtil]::getInstance_0().createImage2_7([ImageCacheFactory]::getInstance_0(), $image_l, [JR]::f32($lastWidth), [JR]::f32($image_l.getWidth_0()), [JR]::f32([JR]::f32($lastHeight) - 20.0), [JR]::f32($image_l.getHeight_0()), $false)
                }
            } else {
                $nextIndex = [JR]::i32($index + 1)
                if (([JR]::eq($this.IMAGE_5[$nextIndex], [NullImage]::NULL_IMAGE))) {
                    $this.IMAGE_5[$nextIndex] = [ImageScaleUtil]::getInstance_0().createImage2_7([ImageCacheFactory]::getInstance_0(), $image_l, [JR]::f32($lastWidth), [JR]::f32($image_l.getWidth_0()), [JR]::f32([JR]::f32($lastHeight) - 28.0), [JR]::f32($image_l.getHeight_0()), $false)
                }
            }
        }
    }
    [void] initOpenGL_1($graphics) {
        $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.INIT)
        $this.image_0 = [GameFeatureImageCacheFactory]::getInstance_0().getWithKey_1([AndroidBasicTitleProgressBar]::RESOURCE)
        $preResourceImageUtil = [PreResourceImageUtil]::getInstance_0()
        $size = $this.IMAGE_5.Length
        $index = 0
        for (; ($index -lt $size); $index++) {
            if ((-not [JR]::eq($this.IMAGE_5[$index], [NullImage]::NULL_IMAGE))) {
                $this.IMAGE_5[$index] = $preResourceImageUtil.encapsulate_1($this.IMAGE_5[$index])
            }
        }
        $this.updateCurrent_0()
    }
    [void] update_1($graphics) {
        $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.UPDATE)
        $this.initOpenGL_1($graphics)
        $this.image_0 = [GameFeatureImageCacheFactory]::getInstance_0().getWithKey_1([AndroidBasicTitleProgressBar]::RESOURCE)
        $preResourceImageUtil = [PreResourceImageUtil]::getInstance_0()
        $size = $this.IMAGE_5.Length
        $index = 0
        for (; ($index -lt $size); $index++) {
            if ((-not [JR]::eq($this.IMAGE_5[$index], [NullImage]::NULL_IMAGE))) {
                $preResourceImageUtil.update_2($graphics, $this.IMAGE_5[$index])
            }
        }
    }
    [object] getImage_1($index) {
        $image_l = [NullImage]::NULL_IMAGE
        if ([Features]::getInstance_0().isFeature_1([MainFeatureFactory]::getInstance_0().FULL_SCREEN)) {
            $image_l = $this.IMAGE_5[$index]
        } else {
            $image_l = $this.IMAGE_5[[JR]::i32($index + 1)]
        }
        return $image_l
        return $null
    }
    [void] paint2_1($graphics) {
        try {
            $this.animation.paintXY_3($graphics, 0, 20)
            ([ProgressCanvas]$this).paint2_1($graphics)
        } catch {
            $jcaughtN92796 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN92796, [Exception])) {
                $e = $jcaughtN92796
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.canvasStrings.PAINT, $e)
            } else {
                throw $jcaughtN92796
            }
        }
    }
    static [void] setBackgroundResource_1($background_l) {
        [AndroidBasicTitleProgressBar]::background = $background_l
    }
    [void] setBackground_1($background_l) {
        ([ProgressCanvas]$this).setBackground_1($background_l)
        $this.updateCurrent_0()
    }
    [void] setPortion_1($portion_l) {
        $this.portion = $portion_l
    }
    [object] getPortion_0() {
        return $this.portion
        return $null
    }
}


