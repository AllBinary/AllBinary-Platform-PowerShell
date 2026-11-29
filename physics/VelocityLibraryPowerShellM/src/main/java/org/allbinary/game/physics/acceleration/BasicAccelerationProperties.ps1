# Generated Code Do Not Modify
# package org.allbinary.game.physics.acceleration

class BasicAccelerationProperties : JObject {
    [object] $forward = 0
    [object] $reverse = 0

    [void] initFields_BasicAccelerationProperties() {
    }
    [object] jinit_BasicAccelerationProperties_2($forward_l, $reverse_l) {
        $this.jinit_JObject_0()
        $this.initFields_BasicAccelerationProperties()
        $this.setForward_1($forward_l)
        $this.setReverse_1($reverse_l)
        return $this
    }
    [void] setReverse_1($reverse_l) {
        $this.reverse = $reverse_l
    }
    [object] getReverse_0() {
        return $this.reverse
        return $null
    }
    [void] setForward_1($forward_l) {
        $this.forward = $forward_l
    }
    [object] getForward_0() {
        return $this.forward
        return $null
    }
}


