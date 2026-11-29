# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas

class StartIntermissionProcessor : Processor {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $gameCanvas = $null
    [object] $WAIT = 0L

    [void] initFields_StartIntermissionProcessor() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.WAIT = 5000L
    }
    [object] jinit_StartIntermissionProcessor_1($gameCanvas_l) {
        $this.jinit_Processor_0()
        $this.initFields_StartIntermissionProcessor()
        $this.gameCanvas = $gameCanvas_l
        return $this
    }
    [void] process_0() {
        if ($this.gameCanvas.getStartIntermissionInterface_0().getTimeDelayHelper_0().isElapsedTNT_1($this.WAIT)) {
            $this.logUtil.putF_3('Intermission End', $this, $this.commonStrings.PROCESS)
            $this.gameCanvas.getStartIntermissionInterface_0().setEnabled_1($false)
        }
    }
}


