# Generated Code Do Not Modify
# package org.allbinary.android

class ToastUtil : JObject {
    [object] $logUtil = $null
    static [object] $instance = $null

    static ToastUtil() {
        [ToastUtil]::instance = [ToastUtil]::new().jinit_ToastUtil_0()
    }

    [void] initFields_ToastUtil() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }

    [object] jinit_ToastUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_ToastUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [ToastUtil]::instance
        return $null
    }
    [void] makeToast_4($view, $context, $message, $time) {
        $view.post_1([ToastUtil_MakeToast]::new().jinit_ToastUtil_MakeToast_3($context, $message, $time))
    }
}

class ToastUtil_MakeToast : JObject {
    static [string] $jinterfaces = ' Runnable '
    [object] $context = $null
    [object] $string = $null
    [object] $time = 0

    [void] initFields_ToastUtil_MakeToast() {
    }
        [object] jinit_ToastUtil_MakeToast_3($context_l, $string_l, $time_l) {
            $this.jinit_JObject_0()
            $this.initFields_ToastUtil_MakeToast()
            $this.context = $context_l
            $this.string = $string_l
            $this.time = $time_l
            return $this
        }
        [void] run_0() {
            $logUtil = [LogUtil]::getInstance_0()
            try {
                [Toast]::makeText_3($this.context, $this.string, $this.time).show_0()
            } catch {
                $jcaughtN68017 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN68017, [Exception])) {
                    $e = $jcaughtN68017
                $commonStrings = [CommonStrings]::getInstance_0()
                $logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.RUN, $e)
                } else {
                    throw $jcaughtN68017
                }
            }
        }
}


