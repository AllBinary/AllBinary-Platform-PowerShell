# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas

class CommandRunnable : JObject {
    static [string] $jinterfaces = ' Runnable '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $commandFormInputProcessor = $null
    [object] $command = $null

    [void] initFields_CommandRunnable() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_CommandRunnable_2($commandFormInputProcessor_l, $command_l) {
        $this.jinit_JObject_0()
        $this.initFields_CommandRunnable()
        $this.commandFormInputProcessor = $commandFormInputProcessor_l
        $this.command = $command_l
        return $this
    }
    [void] run_0() {
        try {
            $this.logUtil.putF_3($this.commonStrings.START_RUNNABLE, $this, $this.commonStrings.RUN)
            $canvas = $this.commandFormInputProcessor.getCanvas_0()
            $commandListener = $canvas.getCustomCommandListener_0()
            $commandListener.commandAction_2($this.command, $canvas)
            $this.logUtil.putF_3($this.commonStrings.END_RUNNABLE, $this, $this.commonStrings.RUN)
        } catch {
            $jcaughtN78264 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN78264, [Exception])) {
                $e = $jcaughtN78264
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.RUN, $e)
            } else {
                throw $jcaughtN78264
            }
        }
    }
}


