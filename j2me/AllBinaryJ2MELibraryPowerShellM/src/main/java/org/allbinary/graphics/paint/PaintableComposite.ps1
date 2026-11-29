# Generated Code Do Not Modify
# package org.allbinary.graphics.paint

class PaintableComposite : Paintable {
    [object] $paintableArray = $null

    [void] initFields_PaintableComposite() {
    }
    [object] jinit_PaintableComposite_1($paintableArray_l) {
        $this.jinit_Paintable_0()
        $this.initFields_PaintableComposite()
        $this.paintableArray = $paintableArray_l
        return $this
    }
    [void] paint_1($graphics) {
        $index = [JR]::i32($this.paintableArray.Length - 1)
        for (; ($index -ge 0); $index--) {
            $this.paintableArray[$index].paint_1($graphics)
        }
    }
    [void] paintThreed_1($graphics) {
        $index = [JR]::i32($this.paintableArray.Length - 1)
        for (; ($index -ge 0); $index--) {
            $this.paintableArray[$index].paintThreed_1($graphics)
        }
    }
}


