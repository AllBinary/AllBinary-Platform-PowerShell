# Generated Code Do Not Modify
# package org.allbinary.game.combat.damage

class DamageUtil : JObject {
    [object] $logUtil = $null
    [object] $COLLIDE = $null
    static [object] $instance = $null

    static DamageUtil() {
        [DamageUtil]::instance = [DamageUtil]::new().jinit_DamageUtil_0()
    }

    [void] initFields_DamageUtil() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.COLLIDE = 'collide'
    }
    static [object] getInstance_0() {
        return [DamageUtil]::instance
        return $null
    }
    [object] jinit_DamageUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_DamageUtil()
        return $this
    }
    [void] process_2($damageableInterface, $damageableInterface2) {
        $damageableInterface.damage_2($damageableInterface2.getDamage_1(0), 0)
    }
    [void] debugDamage_2($collidableInterfaceCompositeInterface1, $collidableInterfaceCompositeInterface) {
        $collidableDestroyableDamageableLayer = $collidableInterfaceCompositeInterface
        $damage = $collidableDestroyableDamageableLayer.getDamage_1(0)
        if (($damage -gt 20000)) {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1('Collision ')
            $stringBuffer.append_1($collidableInterfaceCompositeInterface1.toString_0())
            $stringBuffer.append_1(' with: ')
            $stringBuffer.append_1($collidableInterfaceCompositeInterface.toString_0())
            $stringBuffer.append_1(' damage: ')
            $stringBuffer.appendint_1($damage)
            $this.logUtil.putF_3($stringBuffer.toString_0(), $collidableInterfaceCompositeInterface1, $this.COLLIDE)
        }
    }
}


