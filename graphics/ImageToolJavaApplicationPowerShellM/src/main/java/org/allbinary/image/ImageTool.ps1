# Generated Code Do Not Modify
# package org.allbinary.image

class ImageTool : JObject {
    [object] $logUtil = $null

    [void] initFields_ImageTool() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_ImageTool_0() {
        $this.jinit_JObject_0()
        $this.initFields_ImageTool()
        return $this
    }
    static [void] main_1($args_) {
        [EventQueue]::invokeLater_1([ImageTool_ImageTool_Anon_main_1]::new().jinit_ImageTool_ImageTool_Anon_main_1_0())
    }
}

class ImageTool_ImageTool_Anon_main_1 : ARunnable {

    [void] initFields_ImageTool_ImageTool_Anon_main_1() {
    }
        [object] jinit_ImageTool_ImageTool_Anon_main_1_0() {
            $this.jinit_ARunnable_0()
            $this.initFields_ImageTool_ImageTool_Anon_main_1()
            return $this
        }
        [void] run_0() {
            $logUtil = [LogUtil]::getInstance_0()
            $commonStrings = [CommonStrings]::getInstance_0()
            try {
                $logUtil.putF_3($commonStrings.START, $this, $commonStrings.RUN)
                [ImageToolJFrame]::new().jinit_ImageToolJFrame_0().setVisible_1($true)
            } catch {
                $jcaughtN68195 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN68195, [Exception])) {
                    $e = $jcaughtN68195
                $logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.RUN, $e)
                } else {
                    throw $jcaughtN68195
                }
            }
        }
}


