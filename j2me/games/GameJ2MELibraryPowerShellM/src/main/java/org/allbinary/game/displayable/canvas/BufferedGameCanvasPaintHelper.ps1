# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas

class BufferedGameCanvasPaintHelper : ProcessPaintable {
    [object] $gameCanvas = $null
    [object] $offScreenImage = $null
    [object] $previousImage = $null
    [object] $circularIndexUtil = $null
    [object] $drawCircularIndexUtil = $null
    [object] $anchor = 0
    static [object] $MAX_IMAGES = 4

    [void] initFields_BufferedGameCanvasPaintHelper() {
        $this.gameCanvas = [NullCanvas]::NULL_CANVAS
        $this.offScreenImage = [object[]]::new([BufferedGameCanvasPaintHelper]::MAX_IMAGES)
        $this.previousImage = [NullImage]::NULL_IMAGE
        $this.circularIndexUtil = [CircularIndexUtil]::createInstance_1([BufferedGameCanvasPaintHelper]::MAX_IMAGES)
        $this.drawCircularIndexUtil = [CircularIndexUtil]::createInstanceAt_2([JR]::i32([BufferedGameCanvasPaintHelper]::MAX_IMAGES - 1), [BufferedGameCanvasPaintHelper]::MAX_IMAGES)
        $this.anchor = [Anchor]::TOP_LEFT
    }
    [object] jinit_BufferedGameCanvasPaintHelper_1($gameCanvas_l) {
        $this.jinit_ProcessPaintable_0()
        $this.initFields_BufferedGameCanvasPaintHelper()
        throw [JR]::throwable([Exception]::new().jinit_Exception_1('No Longer Used'))
        return $this
    }
    [void] process_0() {
        $myCanvas = ($this.gameCanvas)
        $myCanvas.draw_1($this.offScreenImage[$this.circularIndexUtil.getIndex_0()].getGraphics_0())
        $this.circularIndexUtil.next_0()
        $this.drawCircularIndexUtil.next_0()
    }
    [void] paint_1($graphics) {
        $this.previousImage = $this.offScreenImage[$this.drawCircularIndexUtil.getIndex_0()]
        $graphics.drawImage_4($this.previousImage, 0, 0, $this.anchor)
    }
}


