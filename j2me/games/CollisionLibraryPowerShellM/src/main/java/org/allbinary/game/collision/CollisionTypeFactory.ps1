# Generated Code Do Not Modify
# package org.allbinary.game.collision

class CollisionTypeFactory : JObject {
    [object] $NONE = $null
    [object] $DAMAGE = $null
    [object] $PICKUP = $null
    [object] $COLLISION = $null
    static [object] $SINGLETON = $null

    static CollisionTypeFactory() {
        [CollisionTypeFactory]::SINGLETON = [CollisionTypeFactory]::new().jinit_CollisionTypeFactory_0()
    }

    [void] initFields_CollisionTypeFactory() {
        $this.NONE = [CollisionType]::new().jinit_CollisionType_1('None')
        $this.DAMAGE = [CollisionType]::new().jinit_CollisionType_1('Damage')
        $this.PICKUP = [CollisionType]::new().jinit_CollisionType_1('Pickup')
        $this.COLLISION = [CollisionType]::new().jinit_CollisionType_1('Collision')
    }

    [object] jinit_CollisionTypeFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_CollisionTypeFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [CollisionTypeFactory]::SINGLETON
        return $null
    }
}


