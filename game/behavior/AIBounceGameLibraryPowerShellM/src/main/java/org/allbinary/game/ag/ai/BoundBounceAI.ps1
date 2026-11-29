# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai

class BoundBounceAI : BasicAI {
    [object] $currentRelativeAngle = 0
    [object] $layerBounds = $null
    [object] $boundsVisitorInterface = $null

    [void] initFields_BoundBounceAI() {
        $this.currentRelativeAngle = 0
    }
    [object] jinit_BoundBounceAI_4($ownerLayerInterface_l, $gameInput_l, $layerBounds_l, $boundsVisitorInterface_l) {
        $this.jinit_BasicAI_2($ownerLayerInterface_l, $gameInput_l)
        $this.initFields_BoundBounceAI()
        $this.layerBounds = $layerBounds_l
        $this.boundsVisitorInterface = $boundsVisitorInterface_l
        return $this
    }
    [void] paint_1($graphics) {
        $rectange = $this.layerBounds.getRectangleP_0()
        $graphics.drawRect_4($rectange.getPoint_0().getX_0(), $rectange.getPoint_0().getY_0(), $rectange.getWidth_0(), $rectange.getHeight_0())
    }
    [void] processAI_1($allBinaryLayerManager) {
        $this.layerBounds.visit_1($this.boundsVisitorInterface)
    }
}


