# Generated Code Do Not Modify
# package org.allbinary.game.layer

class PaintableLayerComposite : Paintable {
    [object] $paintableArray = $null

    [void] initFields_PaintableLayerComposite() {
    }
    [object] jinit_PaintableLayerComposite_1($paintableArray_l) {
        $this.jinit_Paintable_0()
        $this.initFields_PaintableLayerComposite()
        $this.paintableArray = $paintableArray_l
        return $this
    }
    [void] paint_1($graphics) {
        $index = $this.paintableArray.Length
        for (; ((--$index) -ge 0); ) {
            $this.paintableArray[$index].paint_1($graphics)
        }
    }
    [void] paintThreed_1($graphics) {
        $paintableInterface = $null
        $index = $this.paintableArray.Length
        for (; ((--$index) -ge 0); ) {
            $paintableInterface = $this.paintableArray[$index]
            $paintableInterface.paintThreed_1($graphics)
        }
    }
}


