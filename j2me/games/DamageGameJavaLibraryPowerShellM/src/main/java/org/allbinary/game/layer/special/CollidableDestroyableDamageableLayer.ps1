# Generated Code Do Not Modify
# package org.allbinary.game.layer.special

class CollidableDestroyableDamageableLayer : CollidableCompositeLayer {
    static [string] $jinterfaces = ' DestroyableInterface DamageableInterface PickupCompositeInterface SpecialGameInputInterface '
    [object] $groupInterface = $null
    [object] $readyForExplosion_2 = $false
    [object] $initWidth = 0
    [object] $initHeight = 0
    [object] $initX = 0
    [object] $initY = 0
    [object] $initZ = 0
    [object] $partInterfaceArrayP = $null
    [object] $pickupBehavior = $null
    [object] $allBinaryGameLayerManagerP = $null
    [object] $isDraggable = $false
    [object] $isDragged = $false
    [object] $isDropped = $false
    static [object] $NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER = $null
    static [object] $READYFOREXPLOSION_17 = 'ReadyForExplosion: '

    static CollidableDestroyableDamageableLayer() {
        [CollidableDestroyableDamageableLayer]::NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER = [NullUtil]::getInstance_0().NULL_OBJECT
    }

    [void] initFields_CollidableDestroyableDamageableLayer() {
        $this.partInterfaceArrayP = [PartInterfaceUtil]::getZeroArray_0()
        $this.allBinaryGameLayerManagerP = [AllBinaryGameLayerManager]::getNullInstance_0()
        $this.isDraggable = $false
        $this.isDragged = $false
        $this.isDropped = $false
    }
    static [object] getNullInstance_0() {
        if (([JR]::eq([CollidableDestroyableDamageableLayer]::NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER, [NullUtil]::getInstance_0().NULL_OBJECT))) {
            [CollidableDestroyableDamageableLayer]::NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER = [CollidableDestroyableDamageableLayer]::new().jinit_CollidableDestroyableDamageableLayer_4([BasicGroupFactory]::getInstance_0().NONE_ARRAY, [StringUtil]::getInstance_0().EMPTY_STRING, [RectangleFactory]::SINGLETON, [ViewPositionBase]::NULL_VIEW_POSITION)
        }
        return [CollidableDestroyableDamageableLayer]::NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER
        return $null
    }
    [object] jinit_CollidableDestroyableDamageableLayer_4($groupInterface_l, $name_l, $layerInfo, $viewPosition_l) {
        $this.jinit_CollidableCompositeLayer_4($name_l, $layerInfo, $viewPosition_l, [CollidableNeverCollideBehaviorFactory]::getInstance_0())
        $this.initFields_CollidableDestroyableDamageableLayer()
        $this.initWidth = $layerInfo.getWidth_0()
        $this.initHeight = $layerInfo.getHeight_0()
        $this.groupInterface = $groupInterface_l
        $this.pickupBehavior = [PickupBehavior]::getNullInstance_0()
        return $this
    }
    [void] initPosition_0() {
        $this.setPosition_3($this.initX, $this.initY, $this.initZ)
    }
    [void] initPositionXYZ_3($x_l, $y_l, $z_l) {
        $this.initX = $x_l
        $this.initY = $y_l
        $this.initZ = $z_l
    }
    [void] paint_1($graphics) {
        ([CollidableCompositeLayer]$this).paint_1($graphics)
    }
    [void] damage_2($damage, $damageType) {
        throw [JR]::throwable([Exception]::new().jinit_Exception_1($this.commonStrings.NOT_IMPLEMENTED))
    }
    [object] getDamage_1($damageType) {
        throw [JR]::throwable([Exception]::new().jinit_Exception_1($this.commonStrings.NOT_IMPLEMENTED))
        return $null
    }
    [object] isDestroyed_0() {
        throw [JR]::throwable([Exception]::new().jinit_Exception_1($this.commonStrings.NOT_IMPLEMENTED))
        return $null
    }
    [object] getGroupInterface_0() {
        return $this.groupInterface
        return $null
    }
    [void] setGroupInterface_1($teamInterface) {
        $this.groupInterface = $teamInterface
    }
    [void] setAllBinaryGameLayerManager_1($allBinaryGameLayerManager) {
        $this.allBinaryGameLayerManagerP = $allBinaryGameLayerManager
        if (([JR]::isNull($this.allBinaryGameLayerManagerP))) {
            throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        }
    }
    [object] isReadyForExplosion_0() {
        return $this.readyForExplosion_2
        return $null
    }
    [void] setReadyForExplosion_1($isReadyForExplosion) {
        $this.readyForExplosion_2 = $isReadyForExplosion
    }
    [object] getInitWidth_0() {
        return $this.initWidth
        return $null
    }
    [object] getInitHeight_0() {
        return $this.initHeight
        return $null
    }
    [object] getInitX_0() {
        return $this.initX
        return $null
    }
    [object] getInitY_0() {
        return $this.initY
        return $null
    }
    [void] up_0() {
    }
    [void] down_0() {
    }
    [void] right_0() {
    }
    [void] left_0() {
    }
    [void] strafeLeft_0() {
    }
    [void] strafeRight_0() {
    }
    [void] fire_2($layerManager, $gameKeyEvent) {
    }
    [void] special1_2($layerManager, $gameKeyEvent) {
    }
    [void] special2_2($layerManager, $gameKeyEvent) {
    }
    [void] special3_2($layerManager, $gameKeyEvent) {
    }
    [void] special4_2($layerManager, $gameKeyEvent) {
    }
    [void] special5_2($layerManager, $gameKeyEvent) {
    }
    [void] upAnalog_1($yAnalogValue) {
    }
    [void] downAnalog_1($yAnalogValue) {
    }
    [void] rightAnalog_1($xAnalogValue) {
    }
    [void] leftAnalog_1($xAnalogValue) {
    }
    [void] rightTrigger_3($layerManager, $gameKeyEvent, $xAnalogValue) {
    }
    [void] leftTrigger_3($layerManager, $gameKeyEvent, $xAnalogValue) {
    }
    [void] onDestroyed_1($destroyedEvent) {
    }
    [object] getPickupBehavior_0() {
        return $this.pickupBehavior
        return $null
    }
    [void] setPickupBehavior_1($pickupBehavior_l) {
        $this.pickupBehavior = $pickupBehavior_l
    }
    [void] addPart_1($pickedUpLayerInterfaceFactoryInterface) {
    }
    [void] setPartInterfaceArray_1($partInterfaceArray) {
        $this.partInterfaceArrayP = $partInterfaceArray
    }
    [object] getPartInterfaceArray_0() {
        return $this.partInterfaceArrayP
        return $null
    }
    [void] toStringAppend_1($stringBuffer) {
        $commonSeps = [CommonSeps]::getInstance_0()
        $positionStrings = [PositionStrings]::getInstance_0()
        ([CollidableCompositeLayer]$this).toStringAppend_1($stringBuffer)
        $stringBuffer.append_1($commonSeps.NEW_LINE)
        $groupInterfaceArray = $this.getGroupInterface_0()
        $size = $groupInterfaceArray.Length
        $index = 0
        for (; ($index -lt $size); $index++) {
            $stringBuffer.append_1($groupInterfaceArray[$index].toString_0())
            $stringBuffer.append_1($commonSeps.COMMA)
        }
        $pickupBehavior_l = $this.getPickupBehavior_0()
        if ((-not [JR]::isNull($pickupBehavior_l))) {
            $stringBuffer.append_1($commonSeps.NEW_LINE)
            $stringBuffer.append_1($pickupBehavior_l.toString_0())
        }
        $stringBuffer.append_1($commonSeps.NEW_LINE)
        $stringBuffer.append_1([CollidableDestroyableDamageableLayer]::READYFOREXPLOSION_17)
        $stringBuffer.appendboolean_1($this.readyForExplosion_2)
        $stringBuffer.append_1($commonSeps.NEW_LINE)
        $stringBuffer.append_1($this.commonStrings.INIT)
        $stringBuffer.append_1($commonSeps.SPACE)
        $stringBuffer.append_1($positionStrings.X_LABEL)
        $stringBuffer.appendint_1($this.initX)
        $stringBuffer.append_1($positionStrings.Y_LABEL)
        $stringBuffer.appendint_1($this.initX)
        $stringBuffer.append_1($positionStrings.Z_LABEL)
        $stringBuffer.appendint_1($this.initZ)
    }
    [object] toString_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $this.toStringAppend_1($stringBuffer)
        return $stringBuffer.toString_0()
        return $null
    }
}


