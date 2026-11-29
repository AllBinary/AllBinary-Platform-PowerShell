# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log

class GuiLog : JObject {
    [object] $logFormatUtil = $null
    [object] $commonStrings = $null
    static [object] $instance = $null

    static GuiLog() {
        [GuiLog]::instance = [GuiLog]::new().jinit_GuiLog_0()
    }

    [void] initFields_GuiLog() {
        $this.logFormatUtil = [LogFormatUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [GuiLog]::instance
        return $null
    }
    [object] jinit_GuiLog_0() {
        $this.jinit_JObject_0()
        $this.initFields_GuiLog()
        return $this
    }
    [void] showDialog_1($msg) {
        $error_ = [JDialog]::new().jinit_JDialog_0()
        $size = [JR]::imul($msg.length_0(), 9)
        $x = $size
        if (($x -gt 550)) {
            $x = 550
        }
        $error_.getContentPane_0().setLayout_1([GridLayout]::new().jinit_GridLayout_2(1, 1))
        if (($size -gt 255)) {
            $y = 550
            $error_.setSize_2($x, $y)
            $error_.getContentPane_0().add_1([JScrollPane]::new().jinit_JScrollPane_1([JTextArea]::new().jinit_JTextArea_1($msg)))
        } elseif (($size -gt 0)) {
            $y = 50
            $error_.setSize_2($x, $y)
            $error_.getContentPane_0().add_1([JScrollPane]::new().jinit_JScrollPane_1([JLabel]::new().jinit_JLabel_1($msg)))
        }
        $error_.show_0()
    }
    [object] put_3([string]$specialMessage, [object]$anyType, [string]$functionName) {
        return $this.put_4($specialMessage, $anyType, $functionName, $null)
        return $null
    }
    [object] put_4([string]$specialMessage, [object]$anyType, [string]$functionName, [object]$exception) {
        try {
            $data = $this.logFormatUtil.get_4($specialMessage, [JR]::getClass($anyType).getName_0(), $functionName, $exception)
            $this.showDialog_1($data)
            [JSystem]::out.println_1($data)
            return $data
        } catch {
            $jcaughtN68882 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68882, [Exception])) {
                $e = $jcaughtN68882
            [PreLogUtil]::putOE_4($this.commonStrings.EXCEPTION, $this, 'put', $e)
            return 'Logging Error'
            } else {
                throw $jcaughtN68882
            }
        }
        return $null
    }
    [object] put_3([string]$specialMessage, [string]$className, [string]$functionName) {
        return $this.put_4($specialMessage, $className, $functionName, $null)
        return $null
    }
    [object] put_4([string]$specialMessage, [string]$className, [string]$functionName, [object]$exception) {
        try {
            $data = $this.logFormatUtil.get_4($specialMessage, $className, $functionName, $exception)
            $this.showDialog_1($data)
            [JSystem]::out.println_1($data)
            return $data
        } catch {
            $jcaughtN69401 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69401, [Exception])) {
                $e = $jcaughtN69401
            [PreLogUtil]::putOE_4($this.commonStrings.EXCEPTION, $this, 'put', $e)
            return 'Logging Error'
            } else {
                throw $jcaughtN69401
            }
        }
        return $null
    }
}


