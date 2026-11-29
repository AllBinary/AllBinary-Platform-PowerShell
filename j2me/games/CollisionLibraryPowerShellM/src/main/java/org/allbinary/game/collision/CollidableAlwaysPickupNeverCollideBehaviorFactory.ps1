# Generated Code Do Not Modify
# package org.allbinary.game.collision

class CollidableAlwaysPickupNeverCollideBehaviorFactory : CollidableBaseBehaviorFactory {
    [object] $instance = $null
    static [object] $instanceC = $null

    static CollidableAlwaysPickupNeverCollideBehaviorFactory() {
        [CollidableAlwaysPickupNeverCollideBehaviorFactory]::instanceC = [CollidableAlwaysPickupNeverCollideBehaviorFactory]::new().jinit_CollidableAlwaysPickupNeverCollideBehaviorFactory_0()
    }

    [void] initFields_CollidableAlwaysPickupNeverCollideBehaviorFactory() {
        $this.instance = [CollidableAlwaysPickupNeverCollideBehavior]::new().jinit_CollidableAlwaysPickupNeverCollideBehavior_0()
    }

    [object] jinit_CollidableAlwaysPickupNeverCollideBehaviorFactory_0() {
        $this.jinit_CollidableBaseBehaviorFactory_0()
        $this.initFields_CollidableAlwaysPickupNeverCollideBehaviorFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [CollidableAlwaysPickupNeverCollideBehaviorFactory]::instanceC
        return $null
    }
    [object] createBehavior_0() {
        return $this.instance
        return $null
    }
}


