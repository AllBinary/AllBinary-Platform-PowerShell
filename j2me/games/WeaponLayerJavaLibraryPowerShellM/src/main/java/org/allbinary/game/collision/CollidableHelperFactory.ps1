# Generated Code Do Not Modify
# package org.allbinary.game.collision

class CollidableHelperFactory : JObject {

    [void] initFields_CollidableHelperFactory() {
    }

    [object] jinit_CollidableHelperFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_CollidableHelperFactory()
        return $this
    }
    static [object] getInstance_0() {
        if ([Features]::getInstance_0().isFeature_1([GameFeatureFactory]::getInstance_0().COLLISIONS_WITH_SOURCE)) {
            return [CollisionHelper]::new().jinit_CollisionHelper_1([AllBinaryLayer]::NULL_ALLBINARY_LAYER)
        } else {
            return [SourceCollisionHelper]::new().jinit_SourceCollisionHelper_1([AllBinaryLayer]::NULL_ALLBINARY_LAYER)
        }
        return $null
    }
}


