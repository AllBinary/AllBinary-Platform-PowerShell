# Generated Code Do Not Modify
# package org.allbinary.graphics.displayable.screen

class ScreenRepaintProcessor : Processor {
    [object] $displayable = $null

    [void] initFields_ScreenRepaintProcessor() {
    }
    [object] jinit_ScreenRepaintProcessor_1($displayable_l) {
        $this.jinit_Processor_0()
        $this.initFields_ScreenRepaintProcessor()
        $this.displayable = $displayable_l
        return $this
    }
    [void] process_0() {
        [ScreenRepaintUtil]::repaint_1($this.displayable)
    }
}


