# Generated Code Do Not Modify
# package org.allbinary.game.collision

class Collision2DProcessor : CollisionProcessor {

    [void] initFields_Collision2DProcessor() {
    }

    [object] jinit_Collision2DProcessor_0() {
        $this.jinit_CollisionProcessor_0()
        $this.initFields_Collision2DProcessor()
        return $this
    }
    [object] isCollision_2($myLayer, $myLayer2) {
        if ((((($myLayer2.getXP_0() -ge $myLayer.getX2_0()) -or ($myLayer2.getYP_0() -ge $myLayer.getY2_0())) -or ($myLayer2.getX2_0() -le $myLayer.getXP_0())) -or ($myLayer2.getY2_0() -le $myLayer.getYP_0()))) {
            return $false
        } else {
            return $true
        }
        return $null
    }
}


