# Generated Code Do Not Modify
# package org.allbinary.game.physics.acceleration

class GravityUtil : JObject {
    [object] $GAME_GRAVITY_VELOCITY = 0
    [object] $MAX_GAME_VELOCITY = 0
    static [object] $instance = $null

    static GravityUtil() {
        [GravityUtil]::instance = [GravityUtil]::new().jinit_GravityUtil_0()
    }

    [void] initFields_GravityUtil() {
        $this.GAME_GRAVITY_VELOCITY = 1800
        $this.MAX_GAME_VELOCITY = 18000
    }

    [object] jinit_GravityUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_GravityUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [GravityUtil]::instance
        return $null
    }
    [void] process_2($velocityProperties, $customGravity) {
        $velocityProperties.getVelocityYBasicDecimalP_0().addint_1($customGravity)
    }
}


