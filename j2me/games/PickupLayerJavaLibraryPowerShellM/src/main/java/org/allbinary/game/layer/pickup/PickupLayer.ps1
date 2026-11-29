# Generated Code Do Not Modify
# package org.allbinary.game.layer.pickup

class PickupLayer : MultiPlayerGameLayer {
    static [string] $jinterfaces = ' PickedUpLayerInterface PickupableInterface '
    [object] $pickedUpLayerInterfaceFactoryInterface = $null
    [object] $destroyed = $false
    [object] $animationInterface = $null

    [void] initFields_PickupLayer() {
        $this.pickedUpLayerInterfaceFactoryInterface = [CountedPickedUpLayerInterfaceFactory]::NULL_COUNTED_PICKUP_LAYER_FACTORY
        $this.animationInterface = [NullAnimationFactory]::getFactoryInstance_0().getInstance_1(0)
    }
    [object] jinit_PickupLayer_7($name, $remoteInfo_l, $total, $pickedUpLayerInterfaceFactoryInterface_l, $animationInterface_l, $rectangle, $viewPosition) {
        $this.jinit_MultiPlayerGameLayer_5($remoteInfo_l, [BasicGroupFactory]::getInstance_0().NONE_ARRAY, $name, $rectangle, $viewPosition)
        $this.initFields_PickupLayer()
        $this.setCollidableInferface_1([CollidableAlwaysPickupNeverCollideBehaviorFactory]::getInstance_0().createBehavior_0())
        $this.setLayerWidth_1(10)
        $this.setLayerHeight_1(10)
        $this.init_2($pickedUpLayerInterfaceFactoryInterface_l, $animationInterface_l)
        return $this
    }
    [void] init_2($pickedUpLayerInterfaceFactoryInterface_l, $animationInterface_l) {
        $this.pickedUpLayerInterfaceFactoryInterface = $pickedUpLayerInterfaceFactoryInterface_l
        $this.animationInterface = $animationInterface_l
        $this.setDestroyed_1($false)
    }
    [void] initXYZ_3($x, $y, $z) {
        $this.setPosition_3($x, $y, $z)
    }
    [void] paint_1($graphics) {
        $viewPosition = $this.getViewPosition_0()
        $viewX = $viewPosition.getX_0()
        $viewY = $viewPosition.getY_0()
        $this.animationInterface.paintXY_3($graphics, $viewX, $viewY)
    }
    [void] paintThreed_1($graphics) {
        $viewPosition = $this.getViewPosition_0()
        $viewX = $viewPosition.getX_0()
        $viewY = $viewPosition.getY_0()
        $this.animationInterface.paintThreedXYZ_4($graphics, $viewX, $viewY, 3)
    }
    [object] getPickedUpLayerInterfaceFactoryInterface_0() {
        return $this.pickedUpLayerInterfaceFactoryInterface
        return $null
    }
    [void] setPickedUp_0() {
        $this.setDestroyed_1($true)
    }
    [object] isDestroyed_0() {
        return $this.destroyed
        return $null
    }
    [void] setDestroyed_1($destroyed_l) {
        $this.destroyed = $destroyed_l
        if ($this.isDestroyed_0()) {
            [DestroyedLayerProcessor]::getInstance_0().add_1($this)
        }
    }
    [void] damage_2($damage, $damageType) {
    }
    [object] getDamage_1($damageType) {
        return 0
        return $null
    }
    [void] set_1($gl) {
        $openGLSurfaceChangedInterface = $this.animationInterface
        $openGLSurfaceChangedInterface.set_1($gl)
    }
}


