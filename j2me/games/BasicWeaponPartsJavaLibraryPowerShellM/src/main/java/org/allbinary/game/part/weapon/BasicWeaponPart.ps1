# Generated Code Do Not Modify
# package org.allbinary.game.part.weapon

class BasicWeaponPart : JObject {
    static [string] $jinterfaces = ' PartInterface SalvoInterface '
    [object] $animationInterface = $null
    [object] $ownerLayerInterface = $null
    [object] $weaponProperties = $null
    [object] $scoreableInterface = $null
    [object] $relativeRelationship = $null
    static [object] $NULL_BASIC_WEAPON_PART = $null

    static BasicWeaponPart() {
        [BasicWeaponPart]::NULL_BASIC_WEAPON_PART = [BasicWeaponPart]::createBasicWeaponPart_1([NullAnimationFactory]::getFactoryInstance_0().getInstance_1(0))
    }

    [void] initFields_BasicWeaponPart() {
        $this.animationInterface = [NullAnimationFactory]::getFactoryInstance_0().getInstance_1(0)
        $this.ownerLayerInterface = [AllBinaryLayer]::NULL_ALLBINARY_LAYER
        $this.weaponProperties = [WeaponProperties]::NULL_WEAPON_PROPERTIES
        $this.scoreableInterface = [NoScoreable]::getInstance_0()
        $this.relativeRelationship = [RelativeRelationship]::NULL_RELATIVE_RELATIONSHIP
    }
    static [object] createBasicWeaponPart_1($animationInterface_l) {
        return [BasicWeaponPart]::new().jinit_BasicWeaponPart_5($animationInterface_l, [AllBinaryLayer]::NULL_ALLBINARY_LAYER, [WeaponProperties]::NULL_WEAPON_PROPERTIES, [NoScoreable]::getInstance_0(), [RelativeRelationship]::NULL_RELATIVE_RELATIONSHIP)
        return $null
    }
    [object] jinit_BasicWeaponPart_5($animationInterface_l, $sourceLayerInterface, $weaponProperties_l, $scoreableInterface_l, $relativeRelationship_l) {
        $this.jinit_JObject_0()
        $this.initFields_BasicWeaponPart()
        $this.init_4($sourceLayerInterface, $weaponProperties_l, $scoreableInterface_l, $relativeRelationship_l)
        $this.setAnimationInterface_1($animationInterface_l)
        return $this
    }
    [void] init_4($sourceLayerInterface, $weaponProperties_l, $scoreableInterface_l, $relativeRelationship_l) {
        $this.setOwnerLayerInterface_1($sourceLayerInterface)
        $this.setWeaponProperties_1($weaponProperties_l)
        $this.scoreableInterface = $scoreableInterface_l
        $this.relativeRelationship = $relativeRelationship_l
    }
    [void] process_3($allbinaryLayerManager, $angle, $otherAngle) {
        $this.processScore_5($allbinaryLayerManager, $angle, $otherAngle, $this.getWeaponProperties_0(), $this.scoreableInterface)
    }
    [void] processScore_5($allbinaryLayerManager, $angle, $otherAngle, $weaponProperties_l, $scoreableInterface_l) {
        throw [JR]::throwable([Exception]::new().jinit_Exception_1([CommonStrings]::getInstance_0().NOT_IMPLEMENTED))
    }
    [object] getOwnerLayerInterface_0() {
        return $this.ownerLayerInterface
        return $null
    }
    [void] setOwnerLayerInterface_1($ownerLayerInterface_l) {
        $this.ownerLayerInterface = $ownerLayerInterface_l
    }
    [object] getAnimationInterface_0() {
        return $this.animationInterface
        return $null
    }
    [void] setAnimationInterface_1($animationInterface_l) {
        $this.animationInterface = $animationInterface_l
    }
    [void] paint_1($graphics) {
        $viewPosition = $this.getOwnerLayerInterface_0().getViewPosition_0()
        $viewX = $viewPosition.getX_0()
        $viewY = $viewPosition.getY_0()
        $this.animationInterface.paintXY_3($graphics, $viewX, $viewY)
    }
    [void] paintThreed_1($graphics) {
    }
    [object] getWeaponProperties_0() {
        return $this.weaponProperties
        return $null
    }
    [void] setWeaponProperties_1($weaponProperties_l) {
        $this.weaponProperties = $weaponProperties_l
    }
}


