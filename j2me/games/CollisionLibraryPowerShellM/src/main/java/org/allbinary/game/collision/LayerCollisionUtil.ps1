# Generated Code Do Not Modify
# package org.allbinary.game.collision

class LayerCollisionUtil : JObject {
    [object] $collisionProcessor = $null
    static [object] $instance = $null

    static LayerCollisionUtil() {
        [LayerCollisionUtil]::instance = [LayerCollisionUtil]::new().jinit_LayerCollisionUtil_0()
    }

    [void] initFields_LayerCollisionUtil() {
    }
    static [object] getInstance_0() {
        return [LayerCollisionUtil]::instance
        return $null
    }
    [object] jinit_LayerCollisionUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_LayerCollisionUtil()
        $features = [Features]::getInstance_0()
        $gameFeatureFactory = [GameFeatureFactory]::getInstance_0()
        if (([OpenGLFeatureUtil]::getInstance_0().isAnyThreed_0() -and (-not $features.isFeature_1($gameFeatureFactory.COLLISIONS_FORCED_TWO_DIMENSIONAL)))) {
            $this.collisionProcessor = [CollisionThreedProcessor]::new().jinit_CollisionThreedProcessor_0()
        } else {
            $this.collisionProcessor = [Collision2DProcessor]::new().jinit_Collision2DProcessor_0()
        }
        return $this
    }
    [object] isCollision_2($myLayer, $myLayer2) {
        return $this.collisionProcessor.isCollision_2($myLayer, $myLayer2)
        return $null
    }
}


