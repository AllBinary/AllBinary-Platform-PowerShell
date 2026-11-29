# Generated Code Do Not Modify
# package org.allbinary.graphics.canvas.transition.progress

class AndroidTitleProgressBar : ProgressCanvas {
    [object] $showTitleProgressBarRunnable = $null
    [object] $dismissTitleProgressBarRunnable = $null
    [object] $progressDialogPortionSetProgressRunnable = $null
    [object] $progressDialogSetProgressRunnable = $null
    [object] $progressActivity = $null
    [object] $portion = 0

    [void] initFields_AndroidTitleProgressBar() {
        $this.showTitleProgressBarRunnable = [AndroidTitleProgressBar_ShowTitleProgressBarRunnable]::new().jinit_AndroidTitleProgressBar_ShowTitleProgressBarRunnable_1($this)
        $this.dismissTitleProgressBarRunnable = [AndroidTitleProgressBar_DismissTitleProgressBarRunnable]::new().jinit_AndroidTitleProgressBar_DismissTitleProgressBarRunnable_1($this)
        $this.progressDialogPortionSetProgressRunnable = [AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable]::new().jinit_AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable_1($this)
        $this.progressDialogSetProgressRunnable = [AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable]::new().jinit_AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable_1($this)
        $this.progressActivity = [NullProgressActivity]::NULL_PROGRESS_ACTIVITY
        $this.portion = 0
    }
    [object] jinit_AndroidTitleProgressBar_3($title, $backgroundBasicColor_l, $foregroundBasicColor) {
        $this.jinit_ProgressCanvas_3($title, $backgroundBasicColor_l, $foregroundBasicColor)
        $this.initFields_AndroidTitleProgressBar()
        return $this
    }
    [void] init_1($activity) {
        $this.progressActivity = $activity
    }
    [object] isInitialized_0() {
        if ((-not [JR]::eq($this.progressActivity, [NullProgressActivity]::NULL_PROGRESS_ACTIVITY))) {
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
            $this.progressActivity.runOnUiThread_1($this.showTitleProgressBarRunnable)
        } catch {
            $jcaughtN82303 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN82303, [Exception])) {
                $e = $jcaughtN82303
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.START_METHOD_NAME, $e)
            } else {
                throw $jcaughtN82303
            }
        }
    }
    [void] end_0() {
        try {
            $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.END_METHOD_NAME)
            $this.progressActivity.runOnUiThread_1($this.dismissTitleProgressBarRunnable)
            ([ProgressCanvas]$this).end_0()
        } catch {
            $jcaughtN82579 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN82579, [Exception])) {
                $e = $jcaughtN82579
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.END_METHOD_NAME, $e)
            } else {
                throw $jcaughtN82579
            }
        }
    }
    [void] addPortion_3($value_l, $text_l, $index) {
        try {
            ([ProgressCanvas]$this).addPortion_3($value_l, $text_l, $index)
            $this.portion = $value_l
            $this.progressActivity.runOnUiThread_1($this.progressDialogPortionSetProgressRunnable)
        } catch {
            $jcaughtN82855 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN82855, [Exception])) {
                $e = $jcaughtN82855
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.ADD_PORTION, $e)
            } else {
                throw $jcaughtN82855
            }
        }
    }
    [void] addNormalPortion_2($value_l, $text_l) {
        try {
            ([ProgressCanvas]$this).addNormalPortion_2($value_l, $text_l)
            $this.portion = $value_l
            $this.progressActivity.runOnUiThread_1($this.progressDialogPortionSetProgressRunnable)
        } catch {
            $jcaughtN83157 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN83157, [Exception])) {
                $e = $jcaughtN83157
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.ADD_PORTION, $e)
            } else {
                throw $jcaughtN83157
            }
        }
    }
    [void] setValue_1($value_l) {
        try {
            ([ProgressCanvas]$this).setValue_1($value_l)
            $this.progressActivity.runOnUiThread_1($this.progressDialogSetProgressRunnable)
        } catch {
            $jcaughtN83438 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN83438, [Exception])) {
                $e = $jcaughtN83438
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'setValue', $e)
            } else {
                throw $jcaughtN83438
            }
        }
    }
    [void] waitUntilDisplayed_0() {
    }
    [void] paint_1($graphics) {
    }
}

class AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable : JObject {
    static [string] $jinterfaces = ' Runnable '
    [object] $androidTitleProgressBar = $null

    [void] initFields_AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable() {
    }
        [object] jinit_AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable_1($androidTitleProgressBar_l) {
            $this.jinit_JObject_0()
            $this.initFields_AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable()
            $this.androidTitleProgressBar = $androidTitleProgressBar_l
            return $this
        }
        [void] run_0() {
            $logUtil = [LogUtil]::getInstance_0()
            $commonStrings = [CommonStrings]::getInstance_0()
            try {
                $value = [JR]::d2i($this.androidTitleProgressBar.getValue_0())
                $this.androidTitleProgressBar.progressActivity.onTitleProgressBarSetProgress_1($value)
            } catch {
                $jcaughtN80086 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN80086, [Exception])) {
                    $e = $jcaughtN80086
                $logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.RUN, $e)
                } else {
                    throw $jcaughtN80086
                }
            }
        }
}

class AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable : JObject {
    static [string] $jinterfaces = ' Runnable '
    [object] $androidTitleProgressBar = $null

    [void] initFields_AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable() {
    }
        [object] jinit_AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable_1($androidTitleProgressBar_l) {
            $this.jinit_JObject_0()
            $this.initFields_AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable()
            $this.androidTitleProgressBar = $androidTitleProgressBar_l
            return $this
        }
        [void] run_0() {
            $logUtil = [LogUtil]::getInstance_0()
            $commonStrings = [CommonStrings]::getInstance_0()
            try {
                $value = [JR]::d2i((($this.androidTitleProgressBar.getValue_0() + ($this.androidTitleProgressBar.getMaxValue_0() / $this.androidTitleProgressBar.portion))))
                $this.androidTitleProgressBar.progressActivity.onTitleProgressBarSetProgress_1($value)
            } catch {
                $jcaughtN80556 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN80556, [Exception])) {
                    $e = $jcaughtN80556
                $logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.RUN, $e)
                } else {
                    throw $jcaughtN80556
                }
            }
        }
}

class AndroidTitleProgressBar_ShowTitleProgressBarRunnable : JObject {
    static [string] $jinterfaces = ' Runnable '
    [object] $androidTitleProgressBar = $null

    [void] initFields_AndroidTitleProgressBar_ShowTitleProgressBarRunnable() {
    }
        [object] jinit_AndroidTitleProgressBar_ShowTitleProgressBarRunnable_1($androidTitleProgressBar_l) {
            $this.jinit_JObject_0()
            $this.initFields_AndroidTitleProgressBar_ShowTitleProgressBarRunnable()
            $this.androidTitleProgressBar = $androidTitleProgressBar_l
            return $this
        }
        [void] run_0() {
            $logUtil = [LogUtil]::getInstance_0()
            $commonStrings = [CommonStrings]::getInstance_0()
            try {
                $maxValue = [JR]::d2i($this.androidTitleProgressBar.getMaxValue_0())
                $this.androidTitleProgressBar.progressActivity.onShowTitleProgressBar_2($maxValue, $false)
            } catch {
                $jcaughtN81078 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN81078, [Exception])) {
                    $e = $jcaughtN81078
                $logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.RUN, $e)
                } else {
                    throw $jcaughtN81078
                }
            }
        }
}

class AndroidTitleProgressBar_DismissTitleProgressBarRunnable : JObject {
    static [string] $jinterfaces = ' Runnable '
    [object] $androidTitleProgressBar = $null

    [void] initFields_AndroidTitleProgressBar_DismissTitleProgressBarRunnable() {
    }
        [object] jinit_AndroidTitleProgressBar_DismissTitleProgressBarRunnable_1($androidTitleProgressBar_l) {
            $this.jinit_JObject_0()
            $this.initFields_AndroidTitleProgressBar_DismissTitleProgressBarRunnable()
            $this.androidTitleProgressBar = $androidTitleProgressBar_l
            return $this
        }
        [void] run_0() {
            $logUtil = [LogUtil]::getInstance_0()
            $commonStrings = [CommonStrings]::getInstance_0()
            try {
                $this.androidTitleProgressBar.progressActivity.onDismissTitleProgressBar_0()
            } catch {
                $jcaughtN81552 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN81552, [Exception])) {
                    $e = $jcaughtN81552
                $logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.RUN, $e)
                } else {
                    throw $jcaughtN81552
                }
            }
        }
}


