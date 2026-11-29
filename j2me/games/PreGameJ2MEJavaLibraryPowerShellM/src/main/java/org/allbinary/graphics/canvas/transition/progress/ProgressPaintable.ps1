# Generated Code Do Not Modify
# package org.allbinary.graphics.canvas.transition.progress

class ProgressPaintable : Paintable {
    [object] $progressCanvas = $null

    [void] initFields_ProgressPaintable() {
    }
    [object] jinit_ProgressPaintable_1($progressCanvas_l) {
        $this.jinit_Paintable_0()
        $this.initFields_ProgressPaintable()
        $this.progressCanvas = $progressCanvas_l
        return $this
    }
    [void] paint_1($graphics) {
        $this.progressCanvas.paint2_1($graphics)
    }
}


