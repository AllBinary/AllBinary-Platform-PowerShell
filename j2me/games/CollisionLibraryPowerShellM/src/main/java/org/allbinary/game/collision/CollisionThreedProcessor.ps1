# Generated Code Do Not Modify
# package org.allbinary.game.collision

class CollisionThreedProcessor : CollisionProcessor {

    [void] initFields_CollisionThreedProcessor() {
    }

    [object] jinit_CollisionThreedProcessor_0() {
        $this.jinit_CollisionProcessor_0()
        $this.initFields_CollisionThreedProcessor()
        return $this
    }
    [object] isCollision_2($myLayer, $myLayer2) {
        if ((((((($myLayer2.getXP_0() -ge $myLayer.getX2_0()) -or ($myLayer2.getYP_0() -ge $myLayer.getY2_0())) -or ($myLayer2.getX2_0() -le $myLayer.getXP_0())) -or ($myLayer2.getY2_0() -le $myLayer.getYP_0())) -or ($myLayer2.getZP_0() -lt $myLayer.getZ2_0())) -or ($myLayer2.getZ2_0() -gt $myLayer.getZP_0()))) {
            return $false
        } else {
            return $true
        }
        return $null
    }
}


