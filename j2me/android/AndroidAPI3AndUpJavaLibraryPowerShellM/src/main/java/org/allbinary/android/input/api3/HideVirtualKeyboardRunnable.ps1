# Generated Code Do Not Modify
# package org.allbinary.android.input.api3

class HideVirtualKeyboardRunnable : JObject {
    static [string] $jinterfaces = ' Runnable '
    [object] $logUtil = $null
    [object] $activity = $null

    [void] initFields_HideVirtualKeyboardRunnable() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_HideVirtualKeyboardRunnable_1($activity_l) {
        $this.jinit_JObject_0()
        $this.initFields_HideVirtualKeyboardRunnable()
        $this.activity = $activity_l
        return $this
    }
    [void] run_0() {
        $commonStrings = [CommonStrings]::getInstance_0()
        try {
            $inputMethodManager = $this.activity.getSystemService_1([Context]::INPUT_METHOD_SERVICE)
            $viewCompositeInterface = $this.activity
            if (([JR]::isNull($viewCompositeInterface))) {
                [ForcedLogUtil]::log_2('Activity Null', $this)
            }
            $view = $viewCompositeInterface.getView_0()
            if (([JR]::isNull($view.getWindowToken_0()))) {
                $this.logUtil.putF_3('Unable to hide virtual keyboard as window token is null - This usually happens during loading when the view is not attached to a window', $this, $commonStrings.RUN)
                return
            }
            $token = $view.getWindowToken_0()
            $inputMethodManager.hideSoftInputFromWindow_2($token, 0)
        } catch {
            $jcaughtN67689 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN67689, [Exception])) {
                $e = $jcaughtN67689
            $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.RUN, $e)
            } else {
                throw $jcaughtN67689
            }
        }
    }
}


