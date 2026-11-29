# Generated Code Do Not Modify
# package org.allbinary.graphics.paint

class AnimationCompositePaintable : InitUpdatePaintable {
    [object] $animationInterface = $null

    [void] initFields_AnimationCompositePaintable() {
    }
    [object] jinit_AnimationCompositePaintable_1($animationInterface_l) {
        $this.jinit_InitUpdatePaintable_0()
        $this.initFields_AnimationCompositePaintable()
        $this.animationInterface = $animationInterface_l
        return $this
    }
    [void] paint_1($graphics) {
        $this.animationInterface.paintXY_3($graphics, 0, 0)
    }
    [void] paintThreed_1($graphics) {
        $this.animationInterface.paintThreedXYZ_4($graphics, 0, 0, 0)
    }
}


