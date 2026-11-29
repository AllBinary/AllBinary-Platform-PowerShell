# Generated Code Do Not Modify
# package org.allbinary.android.input.api3

class ShowVirtualKeyboardRunnable : JObject {
    static [string] $jinterfaces = ' Runnable '
    [object] $logUtil = $null
    [object] $activity = $null

    [void] initFields_ShowVirtualKeyboardRunnable() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_ShowVirtualKeyboardRunnable_1($activity_l) {
        $this.jinit_JObject_0()
        $this.initFields_ShowVirtualKeyboardRunnable()
        $this.activity = $activity_l
        return $this
    }
    [void] run_0() {
        try {
            $inputMethodManager = $this.activity.getSystemService_1([Context]::INPUT_METHOD_SERVICE)
            $viewCompositeInterface = $this.activity
            if (([JR]::isNull($viewCompositeInterface))) {
                [ForcedLogUtil]::log_2('Activity Null', $this)
            }
            $view = $viewCompositeInterface.getView_0()
            $inputMethodManager.toggleSoftInputFromWindow_3($view.getWindowToken_0(), [InputMethodManager]::SHOW_FORCED, 0)
        } catch {
            $jcaughtN67623 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN67623, [Exception])) {
                $e = $jcaughtN67623
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.RUN, $e)
            } else {
                throw $jcaughtN67623
            }
        }
    }
}


