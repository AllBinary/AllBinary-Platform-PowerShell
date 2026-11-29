# Generated Code Do Not Modify
# package org.allbinary.game.combat.weapon

class WeaponProperties : SimpleWeaponProperties {
    [object] $reloadTime = 0L
    [object] $targetingTime = 0L
    [object] $speed = $null
    [object] $MAX = 0L
    [object] $ZERO = 0
    static [object] $NULL_WEAPON_PROPERTIES = $null
    static [object] $messageSent = $false
    static [object] $DAMAGE = 'Damage: '
    static [object] $RANGE = 'Range: '
    static [object] $RELOAD = 'Reload: '

    static WeaponProperties() {
        [WeaponProperties]::NULL_WEAPON_PROPERTIES = [WeaponProperties]::new().jinit_WeaponProperties_5(0L, 0L, 0L, 0, [JR]::i16(0))
    }

    [void] initFields_WeaponProperties() {
        $this.speed = [BasicDecimal]::ZERO_BIGDECIMAL
        $this.MAX = 10240L
        $this.ZERO = 0
    }
    [object] jinit_WeaponProperties_5($reloadTime_l, $targetingTime_l, $speed_l, $damage_l, $dissipation_l) {
        $this.jinit_SimpleWeaponProperties_0()
        $this.initFields_WeaponProperties()
        if (((($speed_l -lt $this.MAX) -and ($speed_l -ne 0L)) -and (-not [WeaponProperties]::messageSent))) {
            $MESSAGE = 'Danger Danger Danger: Speed probably to slow if using 1 degree calculations as velocity for a single axis could be below 1024: '
            $commonStrings = [CommonStrings]::getInstance_0()
            [PreLogUtil]::put_3([StringMaker]::new().jinit_StringMaker_0().append_1($MESSAGE).appendlong_1($speed_l).toString_0(), $this, $commonStrings.CONSTRUCTOR)
            [WeaponProperties]::messageSent = $true
        }
        $this.setReloadTime_1($reloadTime_l)
        $this.setTargetingTime_1($targetingTime_l)
        $this.setDamage_1($damage_l)
        $this.setDissipation_1($dissipation_l)
        $this.setSpeed_1([BasicDecimal]::new().jinit_BasicDecimal_1($speed_l))
        if (($dissipation_l -ne $this.ZERO)) {
            $unscaledDamage = [JR]::lmul($this.speed.getUnscaled_0(), [long]($damage_l))
            $scaledDissipation = [JR]::imul($dissipation_l, $this.speed.getScaledFactorValue_0())
            $value = ([JR]::ldiv($unscaledDamage, [long]($scaledDissipation)))
            $this.setRange_1([JR]::idiv([JR]::i32(([JR]::lmul($value, 9L))), 10))
        }
        return $this
    }
    [void] setReloadTime_1($reloadTime_l) {
        $this.reloadTime = $reloadTime_l
    }
    [object] getReloadTime_0() {
        return $this.reloadTime
        return $null
    }
    [void] setTargetingTime_1($targetingTime_l) {
        $this.targetingTime = $targetingTime_l
    }
    [object] getTargetingTime_0() {
        return $this.targetingTime
        return $null
    }
    [object] getSpeed_0() {
        return $this.speed
        return $null
    }
    [void] setSpeed_1($speed_l) {
        $this.speed = $speed_l
    }
    [object] getDamageI_1($range_l) {
        return [JR]::i32($this.getDamage_0() - ([JR]::idiv(([JR]::imul($this.getDissipation_0(), $range_l)), $this.speed.getScaled_0())))
        return $null
    }
    [object] toStringArray_0() {
        $index = 0
        $stringArray = [object[]]::new(3)
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringArray[($index++)] = $stringBuffer.append_1([WeaponProperties]::DAMAGE).appendint_1($this.getDamage_0()).toString_0()
        $stringBuffer.delete_2(0, $stringBuffer.length_0())
        $stringArray[($index++)] = $stringBuffer.append_1([WeaponProperties]::RANGE).appendint_1($this.getRange_0()).toString_0()
        $stringBuffer.delete_2(0, $stringBuffer.length_0())
        $stringArray[($index++)] = $stringBuffer.append_1([WeaponProperties]::RELOAD).appendlong_1($this.getReloadTime_0()).toString_0()
        return $stringArray
        return $null
    }
    [object] toString_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1([WeaponProperties]::DAMAGE).appendint_1($this.getDamage_0())
        $stringBuffer.append_1([CommonSeps]::getInstance_0().SPACE)
        $stringBuffer.append_1([WeaponProperties]::RANGE).appendint_1($this.getRange_0())
        $stringBuffer.append_1([CommonSeps]::getInstance_0().SPACE)
        $stringBuffer.append_1([WeaponProperties]::RELOAD).appendlong_1($this.getReloadTime_0())
        return $stringBuffer.toString_0()
        return $null
    }
}


