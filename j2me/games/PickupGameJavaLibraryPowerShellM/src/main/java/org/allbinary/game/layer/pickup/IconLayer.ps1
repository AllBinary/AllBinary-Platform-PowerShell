# Generated Code Do Not Modify
# package org.allbinary.game.layer.pickup

class IconLayer : AllBinaryLayer {
    [object] $animationInterface = $null
    static [object] $NULL_ICON_LAYER = $null

    static IconLayer() {
        [IconLayer]::NULL_ICON_LAYER = [IconLayer]::new().jinit_IconLayer_3([NullAnimationFactory]::getFactoryInstance_0().getInstance_1(0), 0, 0)
    }

    [void] initFields_IconLayer() {
    }
    [object] jinit_IconLayer_3($animationInterface_l, $width_l, $height_l) {
        $this.jinit_AllBinaryLayer_3([StringUtil]::getInstance_0().EMPTY_STRING, [Rectangle]::new().jinit_Rectangle_3([PointFactory]::getInstance_0().ZERO_ZERO, $width_l, $height_l), [ViewPosition]::getInstanceD_0())
        $this.initFields_IconLayer()
        $this.animationInterface = $animationInterface_l
        return $this
    }
    [void] paint_1($graphics) {
        $this.animationInterface.paintXY_3($graphics, $this.x, $this.y)
    }
    [void] paintThreed_1($graphics) {
        $this.animationInterface.paintThreedXYZ_4($graphics, $this.x, $this.y, $this.z)
    }
    [object] getAnimationInterface_0() {
        return $this.animationInterface
        return $null
    }
}


