# Generated Code Do Not Modify
# package org.allbinary.game.behavior.topview

class CharacterFrictionProperties : FrictionProperties {
    [object] $WATER_FRICTION_NOMINATOR = 0
    [object] $AIR_FRICTION_NOMINATOR = 0
    [object] $COLLISION_FRICTION_NOMINATOR = 0

    [void] initFields_CharacterFrictionProperties() {
    }
    [object] jinit_CharacterFrictionProperties_3($airFriction, $waterFriction, $collisionFriction) {
        $this.jinit_FrictionProperties_0()
        $this.initFields_CharacterFrictionProperties()
        $this.AIR_FRICTION_NOMINATOR = [JR]::i32([FrictionData]::getFrictionDenominator_0() - $airFriction)
        $this.COLLISION_FRICTION_NOMINATOR = [JR]::i32([FrictionData]::getFrictionDenominator_0() - $collisionFriction)
        $this.WATER_FRICTION_NOMINATOR = [JR]::i32([FrictionData]::getFrictionDenominator_0() - $waterFriction)
        return $this
    }
    [object] getWATER_FRICTION_NOMINATOR_0() {
        return $this.WATER_FRICTION_NOMINATOR
        return $null
    }
    [object] getAIR_FRICTION_NOMINATOR_0() {
        return $this.AIR_FRICTION_NOMINATOR
        return $null
    }
    [object] getCOLLISION_FRICTION_NOMINATOR_0() {
        return $this.COLLISION_FRICTION_NOMINATOR
        return $null
    }
}


