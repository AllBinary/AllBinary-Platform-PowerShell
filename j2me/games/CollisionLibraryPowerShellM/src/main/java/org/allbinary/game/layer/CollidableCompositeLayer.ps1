# Generated Code Do Not Modify
# package org.allbinary.game.layer

class CollidableCompositeLayer : AllBinaryGameLayer {
    static [string] $jinterfaces = ' CollidableInterfaceCompositeInterface '
    [object] $collidableInferface = $null
    static [object] $NULL_COLLIDABLE_COMPOSITE_LAYER = $null

    static CollidableCompositeLayer() {
        [CollidableCompositeLayer]::NULL_COLLIDABLE_COMPOSITE_LAYER = [NullUtil]::getInstance_0().NULL_OBJECT
    }

    [void] initFields_CollidableCompositeLayer() {
        $this.collidableInferface = [CollidableNeverCollideBehaviorFactory]::getInstance_0().createBehavior_0()
    }
    static [object] getNullInstance_0() {
        if (([JR]::eq([CollidableCompositeLayer]::NULL_COLLIDABLE_COMPOSITE_LAYER, [NullUtil]::getInstance_0().NULL_OBJECT))) {
            [CollidableCompositeLayer]::NULL_COLLIDABLE_COMPOSITE_LAYER = [CollidableCompositeLayer]::new().jinit_CollidableCompositeLayer_4([StringUtil]::getInstance_0().EMPTY_STRING, [RectangleFactory]::SINGLETON, [ViewPositionBase]::NULL_VIEW_POSITION, [CollidableNeverCollideBehaviorFactory]::getInstance_0())
        }
        return [CollidableCompositeLayer]::NULL_COLLIDABLE_COMPOSITE_LAYER
        return $null
    }
    [object] jinit_CollidableCompositeLayer_4($name_l, $layerInfo, $viewPosition_l, $collidableBaseBehaviorFactory) {
        $this.jinit_AllBinaryGameLayer_3($name_l, $layerInfo, $viewPosition_l)
        $this.initFields_CollidableCompositeLayer()
        if ((-not [JR]::eq($collidableBaseBehaviorFactory, [CollidableNeverCollideBehaviorFactory]::getInstance_0()))) {
            $this.setCollidableInferface_1($collidableBaseBehaviorFactory.createBehavior_0())
        }
        return $this
    }
    [object] getArtificialIntelligenceInterface_0() {
        [ForcedLogUtil]::log_2($this.commonStrings.NOT_IMPLEMENTED, $this)
        return [ArtificialIntelligence]::getInstance_0()
        return $null
    }
    [object] getCollidableInferface_0() {
        return $this.collidableInferface
        return $null
    }
    [void] setCollidableInferface_1($collidableInferface_l) {
        $this.collidableInferface = $collidableInferface_l
    }
    [object] implmentsCollidableInterface_0() {
        return $true
        return $null
    }
    [void] toStringAppend_1($stringBuffer) {
        $commonSeps = [CommonSeps]::getInstance_0()
        ([AllBinaryGameLayer]$this).toStringAppend_1($stringBuffer)
        $stringBuffer.append_1($commonSeps.NEW_LINE)
        $stringBuffer.append_1($this.getCollidableInferface_0().toString_0())
    }
    [object] toString_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $this.toStringAppend_1($stringBuffer)
        return $stringBuffer.toString_0()
        return $null
    }
}


