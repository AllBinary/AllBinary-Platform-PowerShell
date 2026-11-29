# Generated Code Do Not Modify
# package org.allbinary.layer.relationship

class RelativeLayerRelationship : RelativeRelationship {
    [object] $layer = $null

    [void] initFields_RelativeLayerRelationship() {
        $this.layer = [AllBinaryLayer]::NULL_ALLBINARY_LAYER
    }
    [object] jinit_RelativeLayerRelationship_3($layer_l, $point, $typesAllowedList_l) {
        $this.jinit_RelativeRelationship_2($point, $typesAllowedList_l)
        $this.initFields_RelativeLayerRelationship()
        $this.layer = $layer_l
        return $this
    }
    [object] getX_0() {
        return ($this.layer.getXP_0() + ([RelativeRelationship]$this).getX_0())
        return $null
    }
    [object] getY_0() {
        return ($this.layer.getYP_0() + ([RelativeRelationship]$this).getY_0())
        return $null
    }
    [object] getZ_0() {
        return ($this.layer.getZP_0() + ([RelativeRelationship]$this).getZ_0())
        return $null
    }
}


