# Generated Code Do Not Modify
# package org.allbinary.canvas

class RunnableCanvasRefreshHelper : Processor {
    [object] $runnableCanvas = $null

    [void] initFields_RunnableCanvasRefreshHelper() {
    }
    [object] jinit_RunnableCanvasRefreshHelper_1($runnableCanvas_l) {
        $this.jinit_Processor_0()
        $this.initFields_RunnableCanvasRefreshHelper()
        $this.runnableCanvas = $runnableCanvas_l
        return $this
    }
    [void] process_0() {
        $this.runnableCanvas.repaint_0()
    }
}


