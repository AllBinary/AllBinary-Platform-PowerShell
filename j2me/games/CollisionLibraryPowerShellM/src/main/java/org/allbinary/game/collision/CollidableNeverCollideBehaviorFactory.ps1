# Generated Code Do Not Modify
# package org.allbinary.game.collision

class CollidableNeverCollideBehaviorFactory : CollidableBaseBehaviorFactory {
    [object] $instance = $null
    static [object] $instanceC = $null

    static CollidableNeverCollideBehaviorFactory() {
        [CollidableNeverCollideBehaviorFactory]::instanceC = [CollidableNeverCollideBehaviorFactory]::new().jinit_CollidableNeverCollideBehaviorFactory_0()
    }

    [void] initFields_CollidableNeverCollideBehaviorFactory() {
        $this.instance = [CollidableNeverCollideBehavior]::new().jinit_CollidableNeverCollideBehavior_1($false)
    }

    [object] jinit_CollidableNeverCollideBehaviorFactory_0() {
        $this.jinit_CollidableBaseBehaviorFactory_0()
        $this.initFields_CollidableNeverCollideBehaviorFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [CollidableNeverCollideBehaviorFactory]::instanceC
        return $null
    }
    [object] createBehavior_0() {
        return $this.instance
        return $null
    }
}


