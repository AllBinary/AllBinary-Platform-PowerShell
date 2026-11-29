# Generated Code Do Not Modify
# package org.allbinary.game.collision

class CollidableBaseBehavior : JObject {
    static [string] $jinterfaces = ' CollidableInterface '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $layerCollisionUtil = $null
    [object] $collidable = $false

    [void] initFields_CollidableBaseBehavior() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.layerCollisionUtil = [LayerCollisionUtil]::getInstance_0()
        $this.collidable = $true
    }
    [object] jinit_CollidableBaseBehavior_1($collidable_l) {
        $this.jinit_JObject_0()
        $this.initFields_CollidableBaseBehavior()
        $this.collidable = $collidable_l
        return $this
    }
    [void] update_0() {
    }
    [object] getName_0() {
        return [JR]::getClass($this).getName_0()
        return $null
    }
    [void] setCollidable_1($collidable_l) {
        $this.collidable = $collidable_l
    }
    [object] isCollidable_1($ownerLayer) {
        return $this.collidable
        return $null
    }
    [void] collide_2($ownerLayer, $allbinaryCollidableLayer) {
        throw [JR]::throwable([Exception]::new().jinit_Exception_1([StringMaker]::new().jinit_StringMaker_0().append_1($this.commonStrings.NOT_IMPLEMENTED).append_1([CommonLabels]::getInstance_0().COLON_SEP).append_1([JR]::getClass($this).getName_0()).toString_0()))
    }
    [object] isCollision_2($ownerLayer, $collisionLayer) {
        return $this.layerCollisionUtil.isCollision_2($ownerLayer, $collisionLayer)
        return $null
    }
    [object] isCollisionInterface_2($ownerLayer, $collidableInterfaceCompositeInterface) {
        return $this.layerCollisionUtil.isCollision_2($ownerLayer, $collidableInterfaceCompositeInterface)
        return $null
    }
    [void] collideInterface_2($ownerLayer, $collidableInterfaceCompositeInterface) {
        throw [JR]::throwable([Exception]::new().jinit_Exception_1($this.commonStrings.NOT_IMPLEMENTED))
    }
    [void] paint_2($ownerLayer, $graphics) {
    }
    [object] getCollisionTypeWith_1($layerInterface) {
        return [CollisionTypeFactory]::getInstance_0().NONE
        return $null
    }
}


